# libpng

smooth_add_bundled_library(libpng
	png.c
	pngerror.c
	pngget.c
	pngmem.c
	pngpread.c
	pngread.c
	pngrio.c
	pngrtran.c
	pngrutil.c
	pngset.c
	pngtrans.c
	pngwio.c
	pngwrite.c
	pngwtran.c
	pngwutil.c)

target_include_directories(libpng PRIVATE ${CMAKE_CURRENT_SOURCE_DIR} ${SMOOTH_SUPPORT_DIR}/libpng)

if(SMOOTH_BUNDLED_ZLIB)
	target_include_directories(libpng PRIVATE ${SMOOTH_SUPPORT_DIR}/zlib)
endif()

if(MSVC)
	# Nothing to disable
elseif("arm" IN_LIST SMOOTH_ARCH OR "arm64" IN_LIST SMOOTH_ARCH)
	target_compile_definitions(libpng PRIVATE PNG_ARM_NEON_OPT=0)
elseif("ppc64" IN_LIST SMOOTH_ARCH)
	target_compile_definitions(libpng PRIVATE PNG_POWERPC_VSX_OPT=0)
elseif("riscv64" IN_LIST SMOOTH_ARCH)
	target_compile_definitions(libpng PRIVATE PNG_RISCV_RVV_OPT=0)
endif()
