 /* The smooth Class Library
  * Copyright (C) 1998-2019 Robert Kausch <robert.kausch@gmx.net>
  *
  * This library is free software; you can redistribute it and/or
  * modify it under the terms of "The Artistic License, Version 2.0".
  *
  * THIS PACKAGE IS PROVIDED "AS IS" AND WITHOUT ANY EXPRESS OR
  * IMPLIED WARRANTIES, INCLUDING, WITHOUT LIMITATION, THE IMPLIED
  * WARRANTIES OF MERCHANTIBILITY AND FITNESS FOR A PARTICULAR PURPOSE. */

#ifndef H_OBJSMOOTH_DRIVER_HTTPS
#define H_OBJSMOOTH_DRIVER_HTTPS

namespace smooth
{
	namespace IO
	{
		class DriverHTTPS;
	};
};

#include "../../definitions.h"
#include "../driver.h"
#include "../../templates/callbacks.h"

namespace smooth
{
	namespace IO
	{
		class SMOOTHAPI DriverHTTPS : public Driver
		{
			private:
				unsigned int	 stream;
				Bool		 closeStream;

				Void		 Connect(const String &, Int, const String &, Int, const String &, const String &, Callback0<Bool> *);
			public:
						 DriverHTTPS(const String &, Int, const String &, Int, const String & = NIL, const String & = NIL);
						 DriverHTTPS(const String &, Int, const String &, Int, const String &, const String &, Callback0<Bool> *);
						~DriverHTTPS();

				Int		 ReadData(UnsignedByte *, Int);
				Int		 WriteData(const UnsignedByte *, Int);

				Bool		 Close();
		};
	};
};

#endif
