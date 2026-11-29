 /* The smooth Class Library
  * Copyright (C) 1998-2026 Robert Kausch <robert.kausch@gmx.net>
  *
  * This library is free software; you can redistribute it and/or
  * modify it under the terms of "The Artistic License, Version 2.0".
  *
  * THIS PACKAGE IS PROVIDED "AS IS" AND WITHOUT ANY EXPRESS OR
  * IMPLIED WARRANTIES, INCLUDING, WITHOUT LIMITATION, THE IMPLIED
  * WARRANTIES OF MERCHANTIBILITY AND FITNESS FOR A PARTICULAR PURPOSE. */

#include <smooth/i18n/unicode.h>

#include <fribidi/fribidi.h>

S::Bool S::I18n::Unicode::IsBidiMark(wchar_t character)
{
	return (character == 0x061C ||				// ALM
		character == 0x200E || character == 0x200F ||	// LRM, RLM
	       (character >= 0x202A && character <= 0x202E) ||	// LRE, RLE, PDF, LRO, RLO
	       (character >= 0x2066 && character <= 0x2069));	// LRI, RLI, FSI, PDI
}

S::String S::I18n::Unicode::IsolateString(const String &string)
{
	/* Find the first strong character, skipping
	 * any bidi marks the string may already contain.
	 */
	for (Int i = 0; i < string.Length(); i++)
	{
		if (IsBidiMark(string[i])) continue;

		FriBidiCharType	 type = fribidi_get_bidi_type(string[i]);

		if (!FRIBIDI_IS_LETTER(type)) continue;

		/* Embed string in LRE...PDF or RLE...PDF.
		 */
		String	 embedding;
		String	 pop;

		embedding[0] = (FRIBIDI_IS_RTL(type) ? 0x202B : 0x202A);
		pop[0]	     = 0x202C;

		return embedding.Append(string).Append(pop);
	}

	return string;
}
