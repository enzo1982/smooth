 /* The smooth Class Library
  * Copyright (C) 1998-2020 Robert Kausch <robert.kausch@gmx.net>
  *
  * This library is free software; you can redistribute it and/or
  * modify it under the terms of "The Artistic License, Version 2.0".
  *
  * THIS PACKAGE IS PROVIDED "AS IS" AND WITHOUT ANY EXPRESS OR
  * IMPLIED WARRANTIES, INCLUDING, WITHOUT LIMITATION, THE IMPLIED
  * WARRANTIES OF MERCHANTIBILITY AND FITNESS FOR A PARTICULAR PURPOSE. */

#include <smooth/io/drivers/driver_socks5.h>

#include "socket.h"

#include <string.h>

/* Copy the UTF-8 bytes of a string. Returns their number, or -1 if there
 * are more than 255.
 */
static S::Int CopyBytes(const S::String &string, unsigned char *bytes)
{
	if (string == NIL) return 0;

	const char	*converted = string.ConvertTo("UTF-8");
	S::Int		 length	   = strlen(converted);

	if (length > 255) return -1;

	memcpy(bytes, converted, length);

	return length;
}

S::IO::DriverSOCKS5::DriverSOCKS5(const String &proxy, Int socksPort, const String &hostName, Int port, const String &uname, const String &passwd) : Driver()
{
	Connect(proxy, socksPort, hostName, port, uname, passwd, NIL);
}

S::IO::DriverSOCKS5::DriverSOCKS5(const String &proxy, Int socksPort, const String &hostName, Int port, const String &uname, const String &passwd, Callback0<Bool> *cancel) : Driver()
{
	Connect(proxy, socksPort, hostName, port, uname, passwd, cancel);
}

S::Void S::IO::DriverSOCKS5::Connect(const String &proxy, Int socksPort, const String &hostName, Int port, const String &uname, const String &passwd, Callback0<Bool> *cancel)
{
	closeStream = False;

	stream	    = Socket::Invalid;
	size	    = -1;

	Socket::SetCancel(this, cancel);

	/* Copy the bytes of the host name, user and password, as the
	 * buffers of the conversions do not stay valid while the cancel
	 * callback runs.
	 */
	unsigned char	 hostNameBytes[256];
	unsigned char	 unameBytes[256];
	unsigned char	 passwdBytes[256];

	Int		 hostNameLen = CopyBytes(hostName, hostNameBytes);
	Int		 unameLen    = CopyBytes(uname, unameBytes);
	Int		 passwdLen   = CopyBytes(passwd, passwdBytes);

	if (hostNameLen <= 0 || unameLen < 0 || passwdLen < 0) { lastError = IO_ERROR_BADPARAM; return; }

	/* Connect to proxy.
	 */
	stream = Socket::Open(this, proxy, socksPort);

	if (stream == Socket::Invalid) { lastError = IO_ERROR_UNEXPECTED; return; }

	closeStream = True;

	/* Negotiate the authentication method.
	 */
	unsigned char	 socksdata[3 + 255 + 255];

	socksdata[0] = 5;				// SOCKS version 5
	socksdata[1] = uname == NIL ? 1 : 2;		// Number of authentication methods
	socksdata[2] = 0x00;				// Method 0x00: No authentication
	socksdata[3] = 0x02;				// Method 0x02: Username / password

	if (!Socket::SendAll(this, stream, socksdata, 2 + socksdata[1])) { Close(); lastError = IO_ERROR_UNEXPECTED; return; }

	/* Read and evaluate response. The proxy must choose one of the
	 * methods we offered.
	 */
	if (!Socket::ReceiveAll(this, stream, socksdata, 2)) { Close(); lastError = IO_ERROR_UNEXPECTED; return; }

	if (socksdata[0] != 5 || (socksdata[1] != 0x00 && (socksdata[1] != 0x02 || uname == NIL))) { Close(); lastError = IO_ERROR_UNEXPECTED; return; }

	if (socksdata[1] == 0x02)
	{
		/* Method 0x02: Username / password
		 */
		socksdata[0] = 1;
		socksdata[1] = unameLen;

		memcpy(socksdata + 2, unameBytes, unameLen);

		socksdata[2 + unameLen] = passwdLen;

		memcpy(socksdata + 3 + unameLen, passwdBytes, passwdLen);

		if (!Socket::SendAll(this, stream, socksdata, 3 + unameLen + passwdLen)) { Close(); lastError = IO_ERROR_UNEXPECTED; return; }

		/* Read and evaluate response.
		 */
		if (!Socket::ReceiveAll(this, stream, socksdata, 2)) { Close(); lastError = IO_ERROR_UNEXPECTED; return; }

		/* Check if proxy accepted username/password.
		 */
		if (socksdata[0] != 1 || socksdata[1] != 0x00) { Close(); lastError = IO_ERROR_UNEXPECTED; return; }
	}

	/* Send connect request.
	 */
	socksdata[0] = 5;	// SOCKS version 5
	socksdata[1] = 0x01;	// Command: Connect
	socksdata[2] = 0x00;	// Reserved field
	socksdata[3] = 0x03;	// Connect type: Domain name
	socksdata[4] = hostNameLen;

	memcpy(socksdata + 5, hostNameBytes, hostNameLen);

	socksdata[5 + hostNameLen] = (port >> 8) & 255;
	socksdata[6 + hostNameLen] =  port	     & 255;

	if (!Socket::SendAll(this, stream, socksdata, 7 + hostNameLen)) { Close(); lastError = IO_ERROR_UNEXPECTED; return; }

	/* Receive and evaluate first 4 bytes of answer.
	 */
	if (!Socket::ReceiveAll(this, stream, socksdata, 4)) { Close(); lastError = IO_ERROR_UNEXPECTED; return; }

	/* Check if connect attempt was successful.
	 */
	if (socksdata[0] != 5 || socksdata[1] != 0x00) { Close(); lastError = IO_ERROR_UNEXPECTED; return; }

	/* Receive rest of answer, the bound address and port.
	 */
	Int	 rest = 0;

	if	(socksdata[3] == 0x01) rest = 4 + 2;	// IPv4 address
	else if (socksdata[3] == 0x04) rest = 16 + 2;	// IPv6 address
	else if (socksdata[3] == 0x03)			// Host name
	{
		if (!Socket::ReceiveAll(this, stream, socksdata + 4, 1)) { Close(); lastError = IO_ERROR_UNEXPECTED; return; }

		rest = socksdata[4] + 2;
	}

	if (rest == 0 || !Socket::ReceiveAll(this, stream, socksdata + 5, rest)) { Close(); lastError = IO_ERROR_UNEXPECTED; return; }
}

S::IO::DriverSOCKS5::~DriverSOCKS5()
{
	Close();

	Socket::RemoveCancel(this);
}

S::Int S::IO::DriverSOCKS5::ReadData(UnsignedByte *data, Int dataSize)
{
	return Socket::Read(this, stream, data, dataSize);
}

S::Int S::IO::DriverSOCKS5::WriteData(const UnsignedByte *data, Int dataSize)
{
	return Socket::Write(this, stream, data, dataSize);
}

S::Bool S::IO::DriverSOCKS5::Close()
{
	if (!closeStream || !Socket::Close(stream)) return False;

	closeStream = False;

	stream	    = Socket::Invalid;

	return True;
}
