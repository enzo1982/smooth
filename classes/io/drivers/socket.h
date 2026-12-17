 /* The smooth Class Library
  * Copyright (C) 2026 Shen-Ta Hsieh
  *
  * This library is free software; you can redistribute it and/or
  * modify it under the terms of "The Artistic License, Version 2.0".
  *
  * THIS PACKAGE IS PROVIDED "AS IS" AND WITHOUT ANY EXPRESS OR
  * IMPLIED WARRANTIES, INCLUDING, WITHOUT LIMITATION, THE IMPLIED
  * WARRANTIES OF MERCHANTIBILITY AND FITNESS FOR A PARTICULAR PURPOSE. */

#ifndef H_OBJSMOOTH_SOCKET
#define H_OBJSMOOTH_SOCKET

#include <smooth/io/driver.h>
#include <smooth/templates/callbacks.h>

/* Socket code that the network drivers share. It is not part of the
 * interface of smooth.
 *
 * The cancel callback of a driver is kept here and not in the driver,
 * so that the drivers keep their size and layout. All functions that
 * wait take the driver, check its cancel callback while they wait, and
 * fail after a cancel.
 */
namespace smooth
{
	namespace IO
	{
		namespace Socket
		{
			const unsigned int	 Invalid = ~0U;

			/* Set or remove the cancel callback of a driver. Once
			 * the callback returned True, the driver stays canceled.
			 */
			Void			 SetCancel(const Driver *, Callback0<Bool> *);
			Void			 RemoveCancel(const Driver *);

			Bool			 HasCancel(const Driver *);
			Bool			 IsCanceled(const Driver *);

			/* Open a TCP connection to a host. Returns the socket,
			 * or Invalid. With a cancel callback, the socket does
			 * not block.
			 */
			unsigned int		 Open(const Driver *, const String &, Int);

			Bool			 FindAddress(const Driver *, const String &, unsigned char *);

			Bool			 SetNonBlocking(unsigned int, Bool);
			Bool			 Close(unsigned int);

			/* Read and write. With a cancel callback, they wait
			 * unless nonBlocking is True, and return 0 after the
			 * timeout in seconds if it is not 0. Without one, they
			 * call recv and send once.
			 */
			Int			 Read(const Driver *, unsigned int, UnsignedByte *, Int, Bool = False, Int = 0);
			Int			 Write(const Driver *, unsigned int, const UnsignedByte *, Int, Bool = False, Int = 0);

			/* Send or receive exactly the given number of bytes,
			 * or fail.
			 */
			Bool			 SendAll(const Driver *, unsigned int, const UnsignedByte *, Int);
			Bool			 ReceiveAll(const Driver *, unsigned int, UnsignedByte *, Int);
		};
	};
};

#endif
