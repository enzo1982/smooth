# Compiler and linker flags shared by all targets.
#
# CMake 3.3 is still supported for building on macOS 10.5, so some newer
# features are not used here:
#
# - target_link_options, the LINK_FLAGS properties are used instead (3.13)
# - INCLUDE_DIRECTORIES and COMPILE_OPTIONS of source files, COMPILE_FLAGS is
#   used instead (3.11)
# - $<COMPILE_LANGUAGE>, which was not supported by the Visual Studio and Xcode
#   generators and only worked for compile options

# cmake_parse_arguments is built in since CMake 3.5.
include(CMakeParseArguments)

set(CMAKE_CXX_SCAN_FOR_MODULES OFF)

# Programs find the libraries in the build tree using rpaths, which are removed
# on installation. Libraries installed in non-standard places keep theirs.
set(CMAKE_INSTALL_RPATH_USE_LINK_PATH ON)

if(APPLE)
	# Use full paths as install names, like other libraries installed to a
	# prefix. Programs in the build tree then do not need rpaths either, which
	# install_name_tool cannot remove before macOS 10.6.
	set(CMAKE_MACOSX_RPATH OFF)

	if(IS_ABSOLUTE "${CMAKE_INSTALL_LIBDIR}")
		set(CMAKE_INSTALL_NAME_DIR "${CMAKE_INSTALL_LIBDIR}")
	else()
		set(CMAKE_INSTALL_NAME_DIR "${CMAKE_INSTALL_PREFIX}/${CMAKE_INSTALL_LIBDIR}")
	endif()
endif()

if(MSVC)
	# Link time code generation (CMake 3.9 and later)
	set(CMAKE_INTERPROCEDURAL_OPTIMIZATION_RELEASE ON)
else()
	include(CheckCCompilerFlag)
	check_c_compiler_flag(-fmacro-prefix-map=/from/=/to/ SMOOTH_HAVE_MACRO_PREFIX_MAP)

	if(NOT SMOOTH_EXCEPTIONS)
		set(CMAKE_CXX_FLAGS "${CMAKE_CXX_FLAGS} -fno-exceptions")
	endif()

	# Projects deriving from smooth classes need to disable RTTI as well.
	if(NOT SMOOTH_RTTI AND NOT SMOOTH_HAIKU)
		set(CMAKE_CXX_FLAGS "${CMAKE_CXX_FLAGS} -fno-rtti")
	endif()
endif()

if(NOT WIN32)
	set(THREADS_PREFER_PTHREAD_FLAG ON)
	find_package(Threads REQUIRED)
endif()

if(APPLE)
	set(deployment "${CMAKE_OSX_DEPLOYMENT_TARGET}")

	if(NOT deployment)
		execute_process(COMMAND sw_vers -productVersion
				OUTPUT_VARIABLE deployment OUTPUT_STRIP_TRAILING_WHITESPACE)
	endif()

	if(deployment VERSION_LESS 11)
		set(SMOOTH_MACOS_MARCH core2)
	else()
		set(SMOOTH_MACOS_MARCH haswell)
	endif()
endif()

# smooth_link_flags(<target> <flag>...) adds linker flags for all configurations.
function(smooth_link_flags target)
	foreach(flag IN LISTS ARGN)
		set_property(TARGET ${target} APPEND_STRING PROPERTY LINK_FLAGS " ${flag}")
	endforeach()
endfunction()

# smooth_config_link_flags(<target> <configuration> <flag>...)
function(smooth_config_link_flags target config)
	string(TOUPPER "${config}" config)

	foreach(flag IN LISTS ARGN)
		set_property(TARGET ${target} APPEND_STRING PROPERTY LINK_FLAGS_${config} " ${flag}")
	endforeach()
endfunction()

# smooth_configure_target(<target> [DEFAULT_VISIBILITY])
#
# Symbols are hidden by default, except in libraries built as standalone DLLs.
function(smooth_configure_target target)
	cmake_parse_arguments(arg "DEFAULT_VISIBILITY" "" "" ${ARGN})

	get_target_property(type ${target} TYPE)

	target_include_directories(${target} PRIVATE "${PROJECT_SOURCE_DIR}/include")

	if(MSVC)
		target_compile_definitions(${target} PRIVATE UNICODE _UNICODE)
		return()
	endif()

	# CMake compiles using absolute paths. Keep them out of __FILE__, which
	# assert() would otherwise embed in the binaries.
	if(SMOOTH_HAVE_MACRO_PREFIX_MAP)
		target_compile_options(${target} PRIVATE "-fmacro-prefix-map=${CMAKE_CURRENT_SOURCE_DIR}/=")
	endif()

	if(NOT arg_DEFAULT_VISIBILITY)
		target_compile_options(${target} PRIVATE -fvisibility=hidden)
	endif()

	target_compile_options(${target} PRIVATE -Wall)

	if(WIN32)
		target_compile_definitions(${target} PRIVATE UNICODE _UNICODE)
	else()
		target_compile_options(${target} PRIVATE -fPIC)
		target_link_libraries(${target} PRIVATE Threads::Threads)
	endif()

	# Tune release builds for each architecture of universal binaries.
	if(APPLE)
		get_target_property(archs ${target} OSX_ARCHITECTURES)

		if(NOT archs)
			set(archs ${CMAKE_OSX_ARCHITECTURES})
		endif()

		# Options are de-duplicated, so each of these values must be unique.
		set(arch_flags)

		if("i386" IN_LIST archs)
			list(APPEND arch_flags -Xarch_i386 -march=prescott)
		endif()

		if("x86_64" IN_LIST archs)
			list(APPEND arch_flags -Xarch_x86_64 -march=${SMOOTH_MACOS_MARCH})
		endif()

		if("ppc" IN_LIST archs)
			list(APPEND arch_flags -Xarch_ppc -mcpu=G4)
		endif()

		if("ppc64" IN_LIST archs)
			list(APPEND arch_flags -Xarch_ppc64 -mcpu=G5)
		endif()

		foreach(flag IN LISTS arch_flags)
			target_compile_options(${target} PRIVATE "$<$<CONFIG:Release>:${flag}>")
		endforeach()
	endif()

	if(type STREQUAL "STATIC_LIBRARY")
		return()
	endif()

	# Strip release builds
	if(APPLE)
		smooth_config_link_flags(${target} Release -Wl,-x)
	else()
		smooth_config_link_flags(${target} Release -s)
	endif()

	if(WIN32)
		smooth_link_flags(${target} -mwindows -Wl,--dynamicbase,--nxcompat)
	endif()
endfunction()

# smooth_configure_shared_library(<target> <name>)
#
# Sets up the file names used for shared libraries on each platform:
#
#   MSVC:    <name>.dll, <name>.lib
#   MinGW:   <name>.dll, lib<name>.a
#   macOS:   lib<name>-0.9.0.dylib
#   others:  lib<name>-0.9.so.0
function(smooth_configure_shared_library target name)
	set_target_properties(${target} PROPERTIES DEFINE_SYMBOL "")

	if(WIN32)
		set_target_properties(${target} PROPERTIES OUTPUT_NAME ${name} PREFIX "")

		if(NOT MSVC)
			set_target_properties(${target} PROPERTIES IMPORT_PREFIX "lib" IMPORT_SUFFIX ".a")
		endif()
	else()
		set_target_properties(${target} PROPERTIES
			OUTPUT_NAME ${name}-${SMOOTH_VERSION}
			VERSION     ${SMOOTH_REVISION}
			SOVERSION   ${SMOOTH_REVISION})
	endif()
endfunction()

# smooth_source_options(FILES <file>... [INCLUDES <dir>...] [DEFINES <def>...] [OPTIONS <option>...])
function(smooth_source_options)
	cmake_parse_arguments(arg "" "" "FILES;INCLUDES;DEFINES;OPTIONS" ${ARGN})

	set(flags)

	foreach(dir IN LISTS arg_INCLUDES)
		if(MSVC)
			set(flags "${flags} /I\"${dir}\"")
		else()
			set(flags "${flags} -I\"${dir}\"")
		endif()
	endforeach()

	foreach(option IN LISTS arg_OPTIONS)
		if(option MATCHES " ")
			set(flags "${flags} \"${option}\"")
		else()
			set(flags "${flags} ${option}")
		endif()
	endforeach()

	if(flags)
		set_property(SOURCE ${arg_FILES} APPEND_STRING PROPERTY COMPILE_FLAGS "${flags}")
	endif()

	if(arg_DEFINES)
		set_property(SOURCE ${arg_FILES} APPEND PROPERTY COMPILE_DEFINITIONS ${arg_DEFINES})
	endif()
endfunction()
