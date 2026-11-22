# zlib

smooth_add_bundled_library(libz
	adler32.c
	compress.c
	crc32.c
	deflate.c
	infback.c
	inffast.c
	inflate.c
	inftrees.c
	trees.c
	uncompr.c
	zutil.c)

target_include_directories(libz PRIVATE ${CMAKE_CURRENT_SOURCE_DIR} ${SMOOTH_SUPPORT_DIR}/zlib)
