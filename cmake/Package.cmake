# CMake package for projects using smooth.
#
# The package is also created in the build folder, so dependent projects can
# use smooth without installing it, which is how it is used on Windows:
#
#   cmake -Dsmooth_DIR=<smooth build folder> ...

# The release version from version.h, e.g. 0.9.11
file(STRINGS include/smooth/version.h version_line REGEX "^#define SMOOTH_VERSION[ \t]")
string(REGEX REPLACE ".*\"([^\"]*)\".*" "\\1" SMOOTH_RELEASE "${version_line}")

# Projects deriving from smooth classes need the same RTTI setting.
if(NOT MSVC AND NOT SMOOTH_RTTI AND NOT SMOOTH_HAIKU)
	set(SMOOTH_NO_RTTI ON)
else()
	set(SMOOTH_NO_RTTI OFF)
endif()

configure_file(cmake/smoothConfig.cmake.in "${PROJECT_BINARY_DIR}/smoothConfig.cmake" @ONLY)
configure_file(cmake/smoothConfigVersion.cmake.in "${PROJECT_BINARY_DIR}/smoothConfigVersion.cmake" @ONLY)

# Shared libraries smooth links to must be exported along with it.
set(targets smooth)

if(TARGET libiconv)
	get_target_property(type libiconv TYPE)

	if(type STREQUAL "SHARED_LIBRARY")
		list(APPEND targets libiconv)
	endif()
endif()

export(TARGETS ${targets} NAMESPACE smooth:: FILE "${PROJECT_BINARY_DIR}/smoothTargets.cmake")
