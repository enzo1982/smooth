 /* The smooth Class Library
  * Copyright (C) 1998-2019 Robert Kausch <robert.kausch@gmx.net>
  *
  * This library is free software; you can redistribute it and/or
  * modify it under the terms of "The Artistic License, Version 2.0".
  *
  * THIS PACKAGE IS PROVIDED "AS IS" AND WITHOUT ANY EXPRESS OR
  * IMPLIED WARRANTIES, INCLUDING, WITHOUT LIMITATION, THE IMPLIED
  * WARRANTIES OF MERCHANTIBILITY AND FITNESS FOR A PARTICULAR PURPOSE. */

#ifndef H_OBJSMOOTH_DRIVER_SOCKET
#define H_OBJSMOOTH_DRIVER_SOCKET

namespace smooth
{
	namespace IO
	{
		class DriverSocket;
	};
};

#include "../../definitions.h"
#include "../driver.h"
#include "../../templates/callbacks.h"

namespace smooth
{
	namespace IO
	{
		/* If a driver for a network connection has a cancel callback,
		 * it checks the callback while it waits for the network, and
		 * fails when the callback returns True. Once the callback
		 * returned True, the driver stays canceled. The callback is
		 * called often, at least every 100 ms while the driver waits,
		 * so it must return fast. It can be called on two threads at
		 * once if one thread reads and another writes, and it must not
		 * throw. It must stay valid for the lifetime of the driver.
		 */
		class SMOOTHAPI DriverSocket : public Driver
		{
			private:
				unsigned int	 stream;
				Bool		 closeStream;

				UnsignedLong	 mode;
				Int		 timeout;

				Void		 Connect(const String &, Int, Callback0<Bool> *);
			public:
						 DriverSocket(const String &, Int);
						 DriverSocket(const String &, Int, Callback0<Bool> *);
						 DriverSocket(unsigned int);
						~DriverSocket();

				Int		 ReadData(UnsignedByte *, Int);
				Int		 WriteData(const UnsignedByte *, Int);

				Bool		 Close();

				Bool		 SetMode(Int);
				Bool		 SetTimeout(Int);
		};

		const UnsignedLong MODE_SOCKET_BLOCKING		= 0;
		const UnsignedLong MODE_SOCKET_NONBLOCKING	= 1;
	};
};

#endif
