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
#include <smooth/misc/math.h>

#include "socket.h"

#if defined __WIN32__
#	include <winsock2.h>
#else
#	include <arpa/inet.h>
#endif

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

	if (hostName == NIL || hostName.Length() > 255) { lastError = IO_ERROR_BADPARAM; return; }

	/* Connect to proxy.
	 */
	stream = Socket::Open(this, proxy, socksPort);

	if (stream == Socket::Invalid) { lastError = IO_ERROR_UNEXPECTED; return; }

	closeStream = True;

	/* Negotiate the authentication method.
	 */
	if (uname == NIL)
	{
		unsigned char	*socksdata = new unsigned char [3];

		socksdata[0] = 5;	// SOCKS version 5
		socksdata[1] = 1;	// One authentication method
		socksdata[2] = 0x00;	// Method 1: No authentication

		if (!Socket::SendAll(this, stream, socksdata, 3)) { delete [] socksdata; Close(); lastError = IO_ERROR_UNEXPECTED; return; }

		/* Read and evaluate response.
		 */
		if (!Socket::ReceiveAll(this, stream, socksdata, 2)) { delete [] socksdata; Close(); lastError = IO_ERROR_UNEXPECTED; return; }

		/* Check if proxy requires authentication.
		 */
		if (socksdata[1] == 0xFF) { delete [] socksdata; Close(); lastError = IO_ERROR_UNEXPECTED; return; }

		delete [] socksdata;
	}
	else
	{
		unsigned char	*socksdata = new unsigned char [4];

		socksdata[0] = 5;	// SOCKS version 5
		socksdata[1] = 2;	// Two authentication methods
		socksdata[2] = 0x00;	// Method 0x00: No authentication
		socksdata[3] = 0x02;	// Method 0x02: Username / password

		if (!Socket::SendAll(this, stream, socksdata, 4)) { delete [] socksdata; Close(); lastError = IO_ERROR_UNEXPECTED; return; }

		/* Read and evaluate response.
		 */
		if (!Socket::ReceiveAll(this, stream, socksdata, 2)) { delete [] socksdata; Close(); lastError = IO_ERROR_UNEXPECTED; return; }

		/* Check if proxy accepted authentication method.
		 */
		if (socksdata[1] == 0xFF) { delete [] socksdata; Close(); lastError = IO_ERROR_UNEXPECTED; return; }

		if (socksdata[1] == 0x02)
		{
			/* Method 0x02: Username / password
			 */
			delete [] socksdata;

			Int	 unameLen  = strlen(uname);
			Int	 passwdLen = passwd != NIL ? strlen(passwd) : 0;

			socksdata = new unsigned char [3 + unameLen + passwdLen];

			socksdata[0] = 1;
			socksdata[1] = unameLen;

			for (Int i = 0; i < unameLen; i++) socksdata[2 + i] = uname[i];

			socksdata[2 + unameLen] = passwdLen;

			for (Int i = 0; i < passwdLen; i++) socksdata[3 + unameLen + i] = passwd[i];

			if (!Socket::SendAll(this, stream, socksdata, 3 + unameLen + passwdLen)) { delete [] socksdata; Close(); lastError = IO_ERROR_UNEXPECTED; return; }

			/* Read and evaluate response.
			 */
			if (!Socket::ReceiveAll(this, stream, socksdata, 2)) { delete [] socksdata; Close(); lastError = IO_ERROR_UNEXPECTED; return; }

			/* Check if proxy accepted username/password.
			 */
			if (socksdata[1] != 0x00) { delete [] socksdata; Close(); lastError = IO_ERROR_UNEXPECTED; return; }
		}

		delete [] socksdata;
	}

	/* Send connect request.
	 */
	unsigned char	*socksdata = new unsigned char [5 + 255 + 2];

	Int	 hostNameLen = strlen(hostName);

	socksdata[0] = 5;	// SOCKS version 5
	socksdata[1] = 0x01;	// Command: Connect
	socksdata[2] = 0x00;	// Reserved field
	socksdata[3] = 0x03;	// Connect type: Domain name
	socksdata[4] = hostNameLen;

	for (Int i = 0; i < hostNameLen; i++) socksdata[5 + i] = hostName[i];

	socksdata[5 + hostNameLen] = htons((short) port) % 256;
	socksdata[6 + hostNameLen] = htons((short) port) / 256;

	if (!Socket::SendAll(this, stream, socksdata, 7 + hostNameLen)) { delete [] socksdata; Close(); lastError = IO_ERROR_UNEXPECTED; return; }

	/* Receive and evaluate first 4 bytes of answer.
	 */
	if (!Socket::ReceiveAll(this, stream, socksdata, 4)) { delete [] socksdata; Close(); lastError = IO_ERROR_UNEXPECTED; return; }

	/* Check if connect attempt was successful.
	 */
	if (socksdata[1] != 0x00) { delete [] socksdata; Close(); lastError = IO_ERROR_UNEXPECTED; return; }

	/* Receive rest of answer.
	 */
	if (socksdata[3] == 0x01)
	{
		/* Read IP address and port.
		 */
		if (!Socket::ReceiveAll(this, stream, socksdata + 4, 6)) { delete [] socksdata; Close(); lastError = IO_ERROR_UNEXPECTED; return; }
	}
	else if (socksdata[3] == 0x03)
	{
		/* Read length of hostname.
		 */
		if (!Socket::ReceiveAll(this, stream, socksdata + 4, 1)) { delete [] socksdata; Close(); lastError = IO_ERROR_UNEXPECTED; return; }

		/* Read hostname and port.
		 */
		if (!Socket::ReceiveAll(this, stream, socksdata + 5, Math::Min(255, socksdata[4]) + 2)) { delete [] socksdata; Close(); lastError = IO_ERROR_UNEXPECTED; return; }
	}

	delete [] socksdata;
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
