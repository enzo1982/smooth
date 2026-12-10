 /* The smooth Class Library
  * Copyright (C) 1998-2020 Robert Kausch <robert.kausch@gmx.net>
  *
  * This library is free software; you can redistribute it and/or
  * modify it under the terms of "The Artistic License, Version 2.0".
  *
  * THIS PACKAGE IS PROVIDED "AS IS" AND WITHOUT ANY EXPRESS OR
  * IMPLIED WARRANTIES, INCLUDING, WITHOUT LIMITATION, THE IMPLIED
  * WARRANTIES OF MERCHANTIBILITY AND FITNESS FOR A PARTICULAR PURPOSE. */

#include <smooth/io/drivers/driver_socks4.h>

#include "socket.h"

#if defined __WIN32__
#	include <winsock2.h>
#else
#	include <arpa/inet.h>
#endif

S::IO::DriverSOCKS4::DriverSOCKS4(const String &proxy, Int socksPort, const String &hostName, Int port) : Driver()
{
	Connect(proxy, socksPort, hostName, port, NIL);
}

S::IO::DriverSOCKS4::DriverSOCKS4(const String &proxy, Int socksPort, const String &hostName, Int port, Callback0<Bool> *cancel) : Driver()
{
	Connect(proxy, socksPort, hostName, port, cancel);
}

S::Void S::IO::DriverSOCKS4::Connect(const String &proxy, Int socksPort, const String &hostName, Int port, Callback0<Bool> *cancel)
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

	/* Send connect request.
	 */
	unsigned char	 address[4];
	Bool		 found = Socket::FindAddress(this, hostName, address);

	/* A canceled lookup must not go on with SOCKS4a.
	 */
	if (Socket::IsCanceled(this)) { Close(); lastError = IO_ERROR_UNEXPECTED; return; }

	if (found)
	{
		unsigned char	*socksdata = new unsigned char [9];

		socksdata[0] = 4;
		socksdata[1] = 1;
		socksdata[2] = htons((short) port) % 256;
		socksdata[3] = htons((short) port) / 256;
		socksdata[4] = address[0];
		socksdata[5] = address[1];
		socksdata[6] = address[2];
		socksdata[7] = address[3];
		socksdata[8] = 0;

		if (!Socket::SendAll(this, stream, socksdata, 9)) { delete [] socksdata; Close(); lastError = IO_ERROR_UNEXPECTED; return; }

		delete [] socksdata;
	}
	else
	{
		Int	 hostNameLen = strlen(hostName);

		unsigned char	*socksdata = new unsigned char [10 + hostNameLen];

		socksdata[0] = 4;
		socksdata[1] = 1;
		socksdata[2] = htons((short) port) % 256;
		socksdata[3] = htons((short) port) / 256;
		socksdata[4] = 0;
		socksdata[5] = 0;
		socksdata[6] = 0;
		socksdata[7] = 1;
		socksdata[8] = 0;

		for (Int i = 0; i < hostNameLen; i++) socksdata[9 + i] = hostName[i];

		socksdata[9 + hostNameLen] = 0;

		if (!Socket::SendAll(this, stream, socksdata, 10 + hostNameLen)) { delete [] socksdata; Close(); lastError = IO_ERROR_UNEXPECTED; return; }

		delete [] socksdata;
	}

	/* Receive answer.
	 */
	unsigned char	*socksdata = new unsigned char [8];

	if (!Socket::ReceiveAll(this, stream, socksdata, 8)) { delete [] socksdata; Close(); lastError = IO_ERROR_UNEXPECTED; return; }

	/* Check if connect attempt was successful.
	 */
	if (socksdata[1] != 90) { delete [] socksdata; Close(); lastError = IO_ERROR_UNEXPECTED; return; }

	delete [] socksdata;
}

S::IO::DriverSOCKS4::~DriverSOCKS4()
{
	Close();

	Socket::RemoveCancel(this);
}

S::Int S::IO::DriverSOCKS4::ReadData(UnsignedByte *data, Int dataSize)
{
	return Socket::Read(this, stream, data, dataSize);
}

S::Int S::IO::DriverSOCKS4::WriteData(const UnsignedByte *data, Int dataSize)
{
	return Socket::Write(this, stream, data, dataSize);
}

S::Bool S::IO::DriverSOCKS4::Close()
{
	if (!closeStream || !Socket::Close(stream)) return False;

	closeStream = False;

	stream	    = Socket::Invalid;

	return True;
}
