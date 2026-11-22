# Bundled libraries

# smooth_add_bundled_library(<target> <source>...)
#
# Targets are named lib<name>, so the files have no additional prefix.
function(smooth_add_bundled_library target)
	add_library(${target} STATIC ${ARGN})
	smooth_configure_target(${target})
	set_target_properties(${target} PROPERTIES PREFIX "" FOLDER libs)

	if(MSVC)
		target_compile_options(${target} PRIVATE /W3)
	endif()
endfunction()

set(SMOOTH_SUPPORT_DIR "${PROJECT_SOURCE_DIR}/include/support")

if(SMOOTH_BUNDLED_LIBFRIBIDI)
	add_subdirectory(fribidi)
endif()

if(SMOOTH_BUNDLED_LIBBZ2)
	add_subdirectory(libbz2)
endif()

if(SMOOTH_BUNDLED_LIBCPUID)
	add_subdirectory(libcpuid)
endif()

if(SMOOTH_BUNDLED_LIBCURL)
	add_subdirectory(libcurl)
endif()

if(SMOOTH_BUNDLED_LIBICONV)
	add_subdirectory(libiconv)
endif()

if(SMOOTH_BUNDLED_LIBJPEG)
	add_subdirectory(libjpeg)
endif()

if(SMOOTH_BUNDLED_LIBPNG)
	add_subdirectory(libpng)
endif()

if(SMOOTH_BUNDLED_LIBWEBP)
	add_subdirectory(libwebp)
endif()

if(SMOOTH_BUNDLED_LIBXML2)
	add_subdirectory(libxml2)
endif()

if(SMOOTH_BUILD_V8)
	add_subdirectory(v8)
endif()

if(SMOOTH_BUNDLED_ZLIB)
	add_subdirectory(zlib)
endif()
