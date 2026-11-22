# GNU libiconv
#
# This is a DLL on Windows, where smooth loads it at runtime in MinGW builds.

set(sources
	iconv.c
	localcharset.c)

if(WIN32)
	add_library(libiconv SHARED ${sources})
	smooth_configure_target(libiconv DEFAULT_VISIBILITY)
	smooth_configure_shared_library(libiconv iconv)
	set_target_properties(libiconv PROPERTIES FOLDER libs)

	if(MSVC)
		target_compile_options(libiconv PRIVATE /W3)
	endif()
else()
	smooth_add_bundled_library(libiconv ${sources})
endif()

target_include_directories(libiconv PRIVATE ${CMAKE_CURRENT_SOURCE_DIR} ${SMOOTH_SUPPORT_DIR}/libiconv)
target_compile_definitions(libiconv PRIVATE BUILDING_LIBICONV)

if(NOT MSVC)
	target_compile_options(libiconv PRIVATE
		-Wno-pointer-to-int-cast
		-Wno-unused-variable
		-Wno-unused-function)
endif()
