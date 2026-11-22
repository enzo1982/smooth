# CMake build for smooth v0.9

# The range selects the policies of up to CMake 4.5. Versions before 3.12 only
# see the 3.3, while CMake 4 refuses projects without a maximum of at least 3.5.
cmake_minimum_required(VERSION 3.3...4.5)

set(CMAKE_USER_MAKE_RULES_OVERRIDE "${CMAKE_CURRENT_SOURCE_DIR}/cmake/CompilerDefaults.cmake")

# These need to be known before the compilers are initialized.
include("${CMAKE_CURRENT_SOURCE_DIR}/cmake/ToolchainDefaults.cmake")

project(smooth LANGUAGES C CXX)

# Show bundled libraries, samples and tools in folders in IDEs
set_property(GLOBAL PROPERTY USE_FOLDERS ON)

# Objective-C++ is compiled as C++, OBJCXX only exists since CMake 3.16.
if(WIN32)
	enable_language(RC)
endif()

set(SMOOTH_VERSION  0.9)
set(SMOOTH_REVISION 0)

include(cmake/Platform.cmake)
include(cmake/Options.cmake)
include(cmake/BuildFlags.cmake)
include(cmake/Resources.cmake)

add_subdirectory(libraries)

include(cmake/SmoothLibrary.cmake)

if(SMOOTH_BUILD_TOOLS)
	add_subdirectory(tools)
endif()

if(SMOOTH_BUILD_SAMPLES)
	add_subdirectory(samples)
endif()

include(cmake/Package.cmake)
include(cmake/Install.cmake)
include(cmake/MaintainerTargets.cmake)
