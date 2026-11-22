# GNU FriBidi

smooth_add_bundled_library(libfribidi
	fribidi.c
	fribidi-arabic.c
	fribidi-bidi.c
	fribidi-bidi-types.c
	fribidi-brackets.c
	fribidi-char-sets.c
	fribidi-char-sets-cap-rtl.c
	fribidi-char-sets-cp1255.c
	fribidi-char-sets-cp1256.c
	fribidi-char-sets-iso8859-6.c
	fribidi-char-sets-iso8859-8.c
	fribidi-char-sets-utf8.c
	fribidi-deprecated.c
	fribidi-joining.c
	fribidi-joining-types.c
	fribidi-mirroring.c
	fribidi-run.c
	fribidi-shape.c)

target_include_directories(libfribidi PRIVATE ${CMAKE_CURRENT_SOURCE_DIR})
target_compile_definitions(libfribidi PRIVATE
	FRIBIDI_LIB_STATIC
	HAVE_STDLIB_H=1
	HAVE_STRING_H=1
	HAVE_STRINGIZE=1)
