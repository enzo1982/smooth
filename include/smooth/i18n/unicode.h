 /* The smooth Class Library
  * Copyright (C) 1998-2026 Robert Kausch <robert.kausch@gmx.net>
  *
  * This library is free software; you can redistribute it and/or
  * modify it under the terms of "The Artistic License, Version 2.0".
  *
  * THIS PACKAGE IS PROVIDED "AS IS" AND WITHOUT ANY EXPRESS OR
  * IMPLIED WARRANTIES, INCLUDING, WITHOUT LIMITATION, THE IMPLIED
  * WARRANTIES OF MERCHANTIBILITY AND FITNESS FOR A PARTICULAR PURPOSE. */

#ifndef H_OBJSMOOTH_I18N_UNICODE
#define H_OBJSMOOTH_I18N_UNICODE

#include "../definitions.h"
#include "../misc/string.h"

namespace smooth
{
	namespace I18n
	{
		class SMOOTHAPI Unicode
		{
			public:
				/* Check whether a character is a bidi formatting mark,
				 * i.e. ALM, LRM, RLM or an embedding, override or
				 * isolate control.
				 */
				static Bool	 IsBidiMark(wchar_t);

				/* Embed a string in LRE...PDF or RLE...PDF depending on
				 * the direction of its first strong character, so it is
				 * laid out independently of surrounding text, e.g. when
				 * appending a file name to a label in a right to left
				 * layout. Strings without strong characters are returned
				 * unchanged.
				 *
				 * Uses embeddings rather than isolates (FSI...PDI), as
				 * older systems and many fonts do not support those.
				 */
				static String	 IsolateString(const String &);
		};
	};
};

#endif
