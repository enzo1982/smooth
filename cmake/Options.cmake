# User options and the defaults for each platform.

include(CMakeDependentOption)

option(SMOOTH_BUILD_TOOLS   "Build the tools" ON)
option(SMOOTH_BUILD_SAMPLES "Build the samples" ON)
option(SMOOTH_RTTI          "Keep RTTI enabled" OFF)
option(SMOOTH_EXCEPTIONS    "Keep C++ exceptions enabled" OFF)

cmake_dependent_option(SMOOTH_BUILD_V8 "Build the smooth-js V8 JavaScript library" OFF "NOT MSVC" OFF)

# Windowing systems. When both are built, one is selected at runtime (see the
# --display:x11|wayland argument).
cmake_dependent_option(SMOOTH_XLIB    "Build the XLib backends" ON "SMOOTH_FREEDESKTOP" OFF)
cmake_dependent_option(SMOOTH_CAIRO   "Build the Cairo graphics backend" ON "SMOOTH_FREEDESKTOP" OFF)
cmake_dependent_option(SMOOTH_WAYLAND "Build the Wayland backends" ON "SMOOTH_FREEDESKTOP;SMOOTH_CAIRO" OFF)

if(SMOOTH_FREEDESKTOP AND NOT SMOOTH_XLIB AND NOT SMOOTH_WAYLAND)
	message(FATAL_ERROR
		"At least one windowing system backend is required. "
		"Enable SMOOTH_XLIB or SMOOTH_WAYLAND (the latter needs SMOOTH_CAIRO).")
endif()

mark_as_advanced(SMOOTH_CAIRO)

# Timers. OpenBSD and Hurd have no usable POSIX timers.
if(SMOOTH_OPENBSD OR SMOOTH_GNU)
	set(default ON)
else()
	set(default OFF)
endif()

cmake_dependent_option(SMOOTH_THREADS_TIMER "Use threads based instead of POSIX timers" ${default} "SMOOTH_FREEDESKTOP" OFF)

# Bundled libraries. MSVC builds always use all of them.
#
#   smooth_bundled_option(<name> <description> [<systems bundling it by default>...])
function(smooth_bundled_option name description)
	set(default OFF)

	foreach(system IN LISTS ARGN)
		if(system STREQUAL "ALL"
		   OR (system STREQUAL "WIN32" AND WIN32)
		   OR (system STREQUAL "APPLE" AND APPLE)
		   OR (system STREQUAL "SUNOS" AND SMOOTH_SUNOS))
			set(default ON)
		endif()
	endforeach()

	cmake_dependent_option(SMOOTH_BUNDLED_${name} "Use the bundled ${description}" ${default} "NOT MSVC" ON)
	set(SMOOTH_BUNDLED_${name} "${SMOOTH_BUNDLED_${name}}" PARENT_SCOPE)
endfunction()

smooth_bundled_option(LIBBZ2     libbz2     WIN32)
smooth_bundled_option(LIBCPUID   libcpuid   ALL)
smooth_bundled_option(LIBCURL    libcurl    WIN32)
smooth_bundled_option(LIBFRIBIDI libfribidi WIN32 APPLE)
smooth_bundled_option(LIBICONV   libiconv   WIN32)
smooth_bundled_option(LIBJPEG    libjpeg    WIN32 APPLE SUNOS)
smooth_bundled_option(LIBPNG     libpng     WIN32 APPLE)
smooth_bundled_option(LIBWEBP    libwebp    ALL)
smooth_bundled_option(LIBXML2    libxml2    WIN32)
smooth_bundled_option(ZLIB       zlib       WIN32 APPLE)

if(CMAKE_CONFIGURATION_TYPES)
	set(SMOOTH_CONFIGS ${CMAKE_CONFIGURATION_TYPES})
else()
	set(SMOOTH_CONFIGS ${CMAKE_BUILD_TYPE})
endif()

# Output folders
#
# MinGW and Unix builds create bin and lib, Visual C++ builds create
# [<platform>/]<configuration>.
set(SMOOTH_OUTPUT_DIR "${PROJECT_BINARY_DIR}" CACHE PATH "Folder to create the output folders in")

if(MSVC)
	if(SMOOTH_ARCH STREQUAL "x86")
		set(dir "${SMOOTH_OUTPUT_DIR}")
	elseif(SMOOTH_ARCH STREQUAL "x86_64")
		set(dir "${SMOOTH_OUTPUT_DIR}/x64")
	else()
		string(TOUPPER ${SMOOTH_ARCH} platform)
		set(dir "${SMOOTH_OUTPUT_DIR}/${platform}")
	endif()

	set(SMOOTH_BINDIR "${dir}")
	set(SMOOTH_LIBDIR "${dir}")
else()
	set(SMOOTH_BINDIR "${SMOOTH_OUTPUT_DIR}/bin")
	set(SMOOTH_LIBDIR "${SMOOTH_OUTPUT_DIR}/lib")
endif()

set(CMAKE_RUNTIME_OUTPUT_DIRECTORY "${SMOOTH_BINDIR}")
set(CMAKE_LIBRARY_OUTPUT_DIRECTORY "${SMOOTH_LIBDIR}")
set(CMAKE_ARCHIVE_OUTPUT_DIRECTORY "${SMOOTH_LIBDIR}")

# Not using $<CONFIG> for this, which needs CMake 3.4
if(MSVC)
	foreach(config IN LISTS SMOOTH_CONFIGS)
		string(TOUPPER "${config}" name)

		foreach(type RUNTIME LIBRARY ARCHIVE)
			set(CMAKE_${type}_OUTPUT_DIRECTORY_${name} "${dir}/${config}")
		endforeach()
	endforeach()
endif()

# Install folders
set(default_includedir include)

if(SMOOTH_HAIKU)
	set(default_includedir develop/headers)

	if(CMAKE_INSTALL_PREFIX_INITIALIZED_TO_DEFAULT)
		set(CMAKE_INSTALL_PREFIX /system/non-packaged CACHE PATH "Install prefix" FORCE)
	endif()
endif()

# GNUInstallDirs is not used, as it picks lib64 on some systems.
set(CMAKE_INSTALL_BINDIR     bin                   CACHE STRING "Folder for programs")
set(CMAKE_INSTALL_LIBDIR     lib                   CACHE STRING "Folder for libraries")
set(CMAKE_INSTALL_INCLUDEDIR ${default_includedir} CACHE STRING "Folder for headers")
