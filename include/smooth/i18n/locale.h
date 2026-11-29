 /* The smooth Class Library
  * Copyright (C) 1998-2026 Robert Kausch <robert.kausch@gmx.net>
  *
  * This library is free software; you can redistribute it and/or
  * modify it under the terms of "The Artistic License, Version 2.0".
  *
  * THIS PACKAGE IS PROVIDED "AS IS" AND WITHOUT ANY EXPRESS OR
  * IMPLIED WARRANTIES, INCLUDING, WITHOUT LIMITATION, THE IMPLIED
  * WARRANTIES OF MERCHANTIBILITY AND FITNESS FOR A PARTICULAR PURPOSE. */

#ifndef H_OBJSMOOTH_I18N_LOCALE
#define H_OBJSMOOTH_I18N_LOCALE

#include "../definitions.h"
#include "../misc/string.h"

namespace smooth
{
	namespace I18n
	{
		class SMOOTHAPI Locale
		{
			public:
				/* Get the language code of the user's locale, e.g. de,
				 * pt_BR or ar_EG@East. Arabic codes get @East appended
				 * in countries using Eastern Arabic numerals.
				 */
				static String	 GetUserDefaultLanguageCode();

				/* Strip country and script codes as well as codesets,
				 * e.g. pt_BR.UTF-8 or ar@East become pt or ar.
				 */
				static String	 GetBaseLanguageCode(const String &);

				/* Get the number format of the user's locale. Native
				 * digits are returned unless the user disabled them.
				 * Returns the ten numerals, the decimal and group
				 * separators, the grouping definition (e.g. 3;0) and
				 * the negative number format (0 = (1.1), 1 = -1.1,
				 * 2 = - 1.1, 3 = 1.1-, 4 = 1.1 -).
				 */
				static Void	 GetLocaleNumberFormat(String &, String &, String &, String &, Int &);
		};
	};
};

#endif
