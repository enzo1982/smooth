 /* The smooth Class Library
  * Copyright (C) 1998-2026 Robert Kausch <robert.kausch@gmx.net>
  *
  * This library is free software; you can redistribute it and/or
  * modify it under the terms of "The Artistic License, Version 2.0".
  *
  * THIS PACKAGE IS PROVIDED "AS IS" AND WITHOUT ANY EXPRESS OR
  * IMPLIED WARRANTIES, INCLUDING, WITHOUT LIMITATION, THE IMPLIED
  * WARRANTIES OF MERCHANTIBILITY AND FITNESS FOR A PARTICULAR PURPOSE. */

#ifndef H_OBJSMOOTH_I18N_NUMBER
#define H_OBJSMOOTH_I18N_NUMBER

#include "../misc/string.h"

namespace smooth
{
	namespace I18n
	{
		class SMOOTHAPI Number
		{
			private:
				static Void	 GetCurrentNumberFormat(String &, String &, String &, String &, Int &);

				static Int	 GetDigitValue(wchar_t);
				static Bool	 IsPercentCharacter(wchar_t);

				static String	 NormalizeNumberString(const String &);
			public:
				/* Format numbers according to the active localization.
				 */
				static String	 GetLocalizedNumberString(Int);
				static String	 GetLocalizedNumberString(Int64);
				static String	 GetLocalizedNumberString(Float, Int = -1);

				/* Localize a number string in the form [+|-]123[.45],
				 * optionally inserting group separators. A percent
				 * sign in front of or after the number, as in 50%,
				 * 50 % or %50, is replaced with the localized one.
				 */
				static String	 LocalizeNumberString(const String &, Bool = True);

				/* Parse localized number strings. Digits of any script,
				 * group separators, bidi marks and the localized as well
				 * as the ASCII decimal separator are accepted.
				 */
				static Int64	 ParseLocalizedInt(const String &);
				static Float	 ParseLocalizedFloat(const String &);

				/* Check whether a character may be part of a localized
				 * number string, e.g. for filtering numeric input.
				 */
				static Bool	 IsNumberCharacter(wchar_t);
		};
	};
};

#endif
