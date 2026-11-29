 /* The smooth Class Library
  * Copyright (C) 1998-2026 Robert Kausch <robert.kausch@gmx.net>
  *
  * This library is free software; you can redistribute it and/or
  * modify it under the terms of "The Artistic License, Version 2.0".
  *
  * THIS PACKAGE IS PROVIDED "AS IS" AND WITHOUT ANY EXPRESS OR
  * IMPLIED WARRANTIES, INCLUDING, WITHOUT LIMITATION, THE IMPLIED
  * WARRANTIES OF MERCHANTIBILITY AND FITNESS FOR A PARTICULAR PURPOSE. */

#include <smooth/i18n/number.h>
#include <smooth/i18n/locale.h>
#include <smooth/i18n/translator.h>
#include <smooth/i18n/unicode.h>
#include <smooth/misc/math.h>

#include <stdio.h>

S::String S::I18n::Number::GetLocalizedNumberString(Int number)
{
	return GetLocalizedNumberString((Int64) number);
}

S::String S::I18n::Number::GetLocalizedNumberString(Int64 number)
{
	return LocalizeNumberString(String::FromInt(number));
}

S::String S::I18n::Number::GetLocalizedNumberString(Float number, Int precision)
{
	/* Values this large have no fractional part and do not fit into a
	 * 64 bit integer, so print their digits using the C library. With
	 * %.0f no decimal point is printed, so the C locale doesn't matter.
	 */
	if (Math::Abs(number) >= 9.0e18)
	{
		char	 buffer[400];

		sprintf(buffer, "%.0f", number);

		String	 nString = buffer;

		if (precision > 0) nString.Append(".").Append(String().FillN('0', precision));

		return LocalizeNumberString(nString);
	}

	/* Use shortest representation if no precision is requested.
	 */
	if (precision < 0) return LocalizeNumberString(String::FromFloat(number));

	/* Round to as many of the requested fractional digits as
	 * fit into a 64 bit integer and pad the rest with zeros.
	 */
	Int	 digits = precision;

	while (digits > 0 && Math::Abs(number) * Math::Pow(10, digits) >= 9.0e18) digits--;

	Int64	 factor	 = (Int64) Math::Pow(10, digits);
	Int64	 value	 = Math::Round(Math::Abs(number) * factor);
	String	 nString = String::FromInt(value / factor);

	if (precision > 0)
	{
		String	 fraction = digits > 0 ? String::FromInt(value % factor) : String();

		nString.Append(".").Append(String().FillN('0', digits - fraction.Length())).Append(fraction).Append(String().FillN('0', precision - digits));
	}

	if (number < 0 && value != 0) nString = String("-").Append(nString);

	return LocalizeNumberString(nString);
}

S::String S::I18n::Number::LocalizeNumberString(const String &number, Bool grouping)
{
	/* Localize a number string in the form [+|-]123[.45]
	 * according to the current locale settings.
	 */
	String	 sNumerals;
	String	 sDecimal;
	String	 sThousand;
	String	 sGrouping;
	Int	 negFormat = 1;

	GetCurrentNumberFormat(sNumerals, sDecimal, sThousand, sGrouping, negFormat);

	Bool	 negative = number.StartsWith("-");
	Bool	 positive = number.StartsWith("+");
	String	 nString  = negative || positive ? number.Tail(number.Length() - 1) : number;

	/* Split off percent signs and the spaces next to them.
	 */
	String	 prefix;
	String	 suffix;

	if (nString.StartsWith("%"))
	{
		Int	 length = 0;

		while (length < nString.Length() && IsPercentCharacter(nString[length])) length++;

		prefix	= nString.Head(length);
		nString = nString.Tail(nString.Length() - length);
	}

	if (nString.EndsWith("%"))
	{
		Int	 length = 0;

		while (length < nString.Length() && IsPercentCharacter(nString[nString.Length() - length - 1])) length++;

		suffix	= nString.Tail(length);
		nString = nString.Head(nString.Length() - length);
	}

	/* Replace numerals.
	 */
	for (Int i = 0; i < nString.Length(); i++)
	{
		if (nString[i] >= '0' && nString[i] <= '9') nString[i] = sNumerals[nString[i] - '0'];
	}

	/* Split integer and fractional part.
	 */
	Int	 point	       = nString.Find(".");
	String	 integer       = point >= 0 ? nString.Head(point) : nString;
	String	 fraction      = point >= 0 ? nString.Tail(nString.Length() - point - 1) : String();
	Int	 integerLength = integer.Length();

	String	 result;

	/* Separate number blocks.
	 */
	const Array<String>	&groupSize = sGrouping.Explode(";");
	Int			 group	   = 0;
	Int			 count	   = 0;

	for (Int i = integerLength - 1; i >= 0; i--)
	{
		if (grouping && groupSize.Length() > group && groupSize.GetNth(group).ToInt() == count++)
		{
			result = String(sThousand).Append(result);

			count = 1;
			group++;

			if (groupSize.Length() > group && groupSize.GetNth(group).ToInt() == 0) group--;
		}

		result = String().FillN(integer[i], 1).Append(result);
	}

	/* Append fractional part.
	 */
	if (point >= 0) result.Append(sDecimal).Append(fraction);

	/* Add localized percent signs. Use the Arabic percent sign with
	 * Arabic-Indic and Persian digits. With Arabic-Indic digits, follow
	 * it with an RLM, similar to the ALM CLDR uses, so it is laid out as
	 * right-to-left text even when followed by left-to-right text.
	 */
	if (prefix.Length() > 0 || suffix.Length() > 0)
	{
		String	 percent = "%";

		if (sNumerals[0] == 0x0660 || sNumerals[0] == 0x06F0)
		{
			percent[0] = 0x066A;

			if (sNumerals[0] == 0x0660) percent[1] = 0x200F;
		}

		result = String(prefix.Replace("%", percent)).Append(result).Append(suffix.Replace("%", percent));
	}

	/* Prefix signs with a bidi mark in right-to-left languages, so they
	 * are displayed in front of the number. Use RLM with Arabic-Indic
	 * digits and LRM otherwise, similar to what CLDR does.
	 */
	String	 minus = "-";
	String	 plus  = "+";

	if (I18n::Translator::defaultTranslator->IsActiveLanguageRightToLeft())
	{
		String	 mark;

		mark[0] = (sNumerals[0] == 0x0660 ? 0x200F : 0x200E);

		minus = String(mark).Append(minus);
		plus  = String(mark).Append(plus);
	}

	if (positive) result = String(plus).Append(result);

	/* Format negative numbers according to the locale.
	 */
	if (negative)
	{
		switch (negFormat)
		{
			case 0:		// (1.1)
				result = String("(").Append(result).Append(")");
				break;
			case 1:		// -1.1
				result = String(minus).Append(result);
				break;
			case 2:		// - 1.1
				result = String(minus).Append(" ").Append(result);
				break;
			case 3:		// 1.1-
				result.Append(minus);
				break;
			case 4:		// 1.1 -
				result.Append(" ").Append(minus);
				break;
		}
	}

	return result;
}

S::Int64 S::I18n::Number::ParseLocalizedInt(const String &number)
{
	return NormalizeNumberString(number).ToInt();
}

S::Float S::I18n::Number::ParseLocalizedFloat(const String &number)
{
	return NormalizeNumberString(number).ToFloat();
}

S::Bool S::I18n::Number::IsNumberCharacter(wchar_t character)
{
	if (GetDigitValue(character) >= 0 || Unicode::IsBidiMark(character)) return True;

	/* Check for signs, separators and spaces used for grouping.
	 */
	if (character == '-'	|| character == '+'    || character == 0x2212 ||
	    character == '.'	|| character == 0x066B || character == 0x066C ||
	    character == 0x00A0 || character == 0x2009 || character == 0x202F) return True;

	/* Check for localized separators.
	 */
	String	 sNumerals;
	String	 sDecimal;
	String	 sThousand;
	String	 sGrouping;
	Int	 negFormat = 1;

	GetCurrentNumberFormat(sNumerals, sDecimal, sThousand, sGrouping, negFormat);

	return (character == sDecimal[0] || character == sThousand[0]);
}

S::String S::I18n::Number::NormalizeNumberString(const String &number)
{
	/* Convert a localized number string to the form [-]123[.45].
	 */
	String	 sNumerals;
	String	 sDecimal;
	String	 sThousand;
	String	 sGrouping;
	Int	 negFormat = 1;

	GetCurrentNumberFormat(sNumerals, sDecimal, sThousand, sGrouping, negFormat);

	Bool	 negative = False;
	Bool	 point	  = False;
	String	 result;

	for (Int i = 0; i < number.Length(); i++)
	{
		wchar_t	 character = number[i];
		Int	 digit	   = GetDigitValue(character);

		if (digit >= 0) { result[result.Length()] = '0' + digit; continue; }

		/* Skip bidi marks and group separators. Check for the localized
		 * group separator first, as it might be a period.
		 */
		if (Unicode::IsBidiMark(character) || character == sThousand[0] ||
		    character == 0x066C	  || character == 0x00A0       ||
		    character == 0x2009	  || character == 0x202F) continue;

		/* Check signs, which may also appear after the number in
		 * logical order in strings from right-to-left languages.
		 */
		if (character == '-' || character == 0x2212) { negative = True; continue; }
		if (character == '+')			     {			continue; }

		/* Accept localized and ASCII decimal separators.
		 */
		if (!point && (character == sDecimal[0] || character == '.' || character == 0x066B)) { point = True; result[result.Length()] = '.'; continue; }

		/* Stop at any other character.
		 */
		break;
	}

	if (result.Length() == 0) result = "0";
	if (negative)		  result = String("-").Append(result);

	return result;
}

S::Void S::I18n::Number::GetCurrentNumberFormat(String &sNumerals, String &sDecimal, String &sThousand, String &sGrouping, Int &negFormat)
{
	/* Get number format from the active translation. The format
	 * consists of the ten numerals followed by the decimal and
	 * group separators and the grouping definition.
	 */
	static const String	 defaultFormat = "0123456789.,3;0";

	String	 sFormat = I18n::Translator::defaultTranslator->TranslateString(defaultFormat);

	if (sFormat.Length() < 13) sFormat = defaultFormat;

	sNumerals = sFormat.Head(10);
	sDecimal  = sFormat.SubString(10, 1);
	sThousand = sFormat.SubString(11, 1);
	sGrouping = sFormat.SubString(12, sFormat.Length() - 12);
	negFormat = 1;

	/* Get the system's number format.
	 */
	String	 lNumerals;
	String	 lDecimal;
	String	 lThousand;
	String	 lGrouping;
	Int	 lNegFormat = 1;

	Locale::GetLocaleNumberFormat(lNumerals, lDecimal, lThousand, lGrouping, lNegFormat);

	/* Use system settings if the translation does not define a format.
	 */
	if (sFormat == defaultFormat)
	{
		sDecimal  = lDecimal;
		sThousand = lThousand;
		sGrouping = lGrouping;
		negFormat = lNegFormat;
	}

	/* Use Western digits if the user disabled native digits in the
	 * system settings and the active language is the language of
	 * the user's locale.
	 */
	if (sNumerals[0] != '0' && lNumerals[0] == '0')
	{
		const String	&activeID = I18n::Translator::defaultTranslator->GetActiveLanguageID();
		String		 language = activeID.Tail(activeID.Length() - activeID.Find("_") - 1);

		if (Locale::GetBaseLanguageCode(language) == Locale::GetBaseLanguageCode(Locale::GetUserDefaultLanguageCode())) sNumerals = "0123456789";
	}
}

S::Int S::I18n::Number::GetDigitValue(wchar_t character)
{
	/* Zero digits of Unicode decimal digit ranges in the BMP.
	 */
	static const Int	 zeros[] = { 0x0030, 0x0660, 0x06F0, 0x07C0, 0x0966, 0x09E6, 0x0A66, 0x0AE6, 0x0B66, 0x0BE6, 0x0C66, 0x0CE6,
					     0x0D66, 0x0DE6, 0x0E50, 0x0ED0, 0x0F20, 0x1040, 0x1090, 0x17E0, 0x1810, 0x1946, 0x19D0, 0x1A80,
					     0x1A90, 0x1B50, 0x1BB0, 0x1C40, 0x1C50, 0xA620, 0xA8D0, 0xA900, 0xA9D0, 0xA9F0, 0xAA50, 0xABF0,
					     0xFF10, 0 };

	for (Int i = 0; zeros[i] != 0; i++)
	{
		if (character >= zeros[i] && character <= zeros[i] + 9) return character - zeros[i];
	}

	return -1;
}

S::Bool S::I18n::Number::IsPercentCharacter(wchar_t character)
{
	return (character == '%' || character == ' ' || character == 0x00A0 || character == 0x202F);
}
