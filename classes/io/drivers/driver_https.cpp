 /* The smooth Class Library
  * Copyright (C) 1998-2019 Robert Kausch <robert.kausch@gmx.net>
  *
  * This library is free software; you can redistribute it and/or
  * modify it under the terms of "The Artistic License, Version 2.0".
  *
  * THIS PACKAGE IS PROVIDED "AS IS" AND WITHOUT ANY EXPRESS OR
  * IMPLIED WARRANTIES, INCLUDING, WITHOUT LIMITATION, THE IMPLIED
  * WARRANTIES OF MERCHANTIBILITY AND FITNESS FOR A PARTICULAR PURPOSE. */

#include <smooth/io/drivers/driver_https.h>

#include "socket.h"

#include <string.h>

S::IO::DriverHTTPS::DriverHTTPS(const String &proxy, Int httpPort, const String &hostName, Int port, const String &uname, const String &passwd) : Driver()
{
	Connect(proxy, httpPort, hostName, port, uname, passwd, NIL);
}

S::IO::DriverHTTPS::DriverHTTPS(const String &proxy, Int httpPort, const String &hostName, Int port, const String &uname, const String &passwd, Callback0<Bool> *cancel) : Driver()
{
	Connect(proxy, httpPort, hostName, port, uname, passwd, cancel);
}

S::Void S::IO::DriverHTTPS::Connect(const String &proxy, Int httpPort, const String &hostName, Int port, const String &uname, const String &passwd, Callback0<Bool> *cancel)
{
	closeStream = False;

	stream	    = Socket::Invalid;
	size	    = -1;

	Socket::SetCancel(this, cancel);

	if (hostName.Length() > 255) { lastError = IO_ERROR_BADPARAM; return; }

	/* Connect to proxy.
	 */
	stream = Socket::Open(this, proxy, httpPort);

	if (stream == Socket::Invalid) { lastError = IO_ERROR_UNEXPECTED; return; }

	closeStream = True;

	/* Send connect request.
	 */
	String	 connect = String("CONNECT ").Append(hostName).Append(":").Append(String::FromInt(port)).Append(" HTTP/1.1\n");

	if (uname != NIL) connect.Append("Proxy-authentication: Basic ").Append(String(String(uname).Append(":").Append(passwd)).EncodeBase64()).Append("\n");

	connect.Append("\n");

	/* Copy the bytes of the request, as the buffer of the conversion
	 * does not stay valid while the cancel callback runs.
	 */
	Int		 requestLength = connect.Length();
	UnsignedByte	*request       = new UnsignedByte [requestLength];

	memcpy(request, (const char *) connect, requestLength);

	Bool	 sent = Socket::SendAll(this, stream, request, requestLength);

	delete [] request;

	if (!sent) { Close(); lastError = IO_ERROR_UNEXPECTED; return; }

	/* Receive answer.
	 */
	String	 answer;
	char	 c[2] = { 0, 0 };

	while (!(answer.EndsWith("\n\n") || answer.EndsWith("\r\n\r\n")))
	{
		if (!Socket::ReceiveAll(this, stream, (UnsignedByte *) c, 1)) { Close(); lastError = IO_ERROR_UNEXPECTED; return; }

		answer.Append(c);
	}

	/* Check if connect attempt was successful.
	 */
	if (answer.SubString(9, 3) != "200") { Close(); lastError = IO_ERROR_UNEXPECTED; return; }
}

S::IO::DriverHTTPS::~DriverHTTPS()
{
	Close();

	Socket::RemoveCancel(this);
}

S::Int S::IO::DriverHTTPS::ReadData(UnsignedByte *data, Int dataSize)
{
	return Socket::Read(this, stream, data, dataSize);
}

S::Int S::IO::DriverHTTPS::WriteData(const UnsignedByte *data, Int dataSize)
{
	return Socket::Write(this, stream, data, dataSize);
}

S::Bool S::IO::DriverHTTPS::Close()
{
	if (!closeStream || !Socket::Close(stream)) return False;

	closeStream = False;

	stream	    = Socket::Invalid;

	return True;
}
