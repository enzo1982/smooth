# libxml2

smooth_add_bundled_library(libxml2
	buf.c
	chvalid.c
	dict.c
	encoding.c
	entities.c
	error.c
	globals.c
	hash.c
	list.c
	parser.c
	parserInternals.c
	SAX2.c
	threads.c
	tree.c
	uri.c
	valid.c
	xmlIO.c
	xmlmemory.c
	xmlreader.c
	xmlsave.c
	xmlstring.c
	xmlwriter.c)

target_include_directories(libxml2 PRIVATE ${CMAKE_CURRENT_SOURCE_DIR}/include ${SMOOTH_SUPPORT_DIR}/libxml2)

if(SMOOTH_BUNDLED_LIBICONV)
	target_include_directories(libxml2 PRIVATE ${SMOOTH_SUPPORT_DIR}/libiconv)
endif()

if(NOT MSVC)
	target_compile_definitions(libxml2 PRIVATE NOLIBTOOL LIBXML_STATIC)
endif()
