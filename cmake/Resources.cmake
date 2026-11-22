# Windows resources
#
# windres from older binutils cannot preprocess files if the source path or an
# include path contains spaces, which rules out CMake's built-in rule as that
# passes absolute paths. So run windres in the folder of the .rc file instead.
# This also adds the dependencies on headers and icons, which windres cannot
# report.

# smooth_add_resources(<target> <.rc file> [<dependency>...])
function(smooth_add_resources target rc)
	get_filename_component(rc "${rc}" ABSOLUTE)
	get_filename_component(dir "${rc}" DIRECTORY)
	get_filename_component(file "${rc}" NAME)

	set(depends "${rc}" "${PROJECT_SOURCE_DIR}/include/smooth/version.h")

	foreach(dependency IN LISTS ARGN)
		get_filename_component(dependency "${dependency}" ABSOLUTE)
		list(APPEND depends "${dependency}")
	endforeach()

	if(MSVC)
		set_property(SOURCE "${rc}" APPEND PROPERTY COMPILE_DEFINITIONS SMOOTH_DLL)
		set_property(SOURCE "${rc}" APPEND PROPERTY OBJECT_DEPENDS "${depends}")
		target_sources(${target} PRIVATE "${rc}")
		return()
	endif()

	if(CMAKE_HOST_WIN32)
		separate_arguments(flags WINDOWS_COMMAND "${CMAKE_RC_FLAGS}")
	else()
		separate_arguments(flags UNIX_COMMAND "${CMAKE_RC_FLAGS}")
	endif()

	# windres defaults to x64, even in toolchains with a 32 bit gcc.
	if(SMOOTH_ARCH STREQUAL "x86")
		list(APPEND flags --target=pe-i386)
	elseif(SMOOTH_ARCH STREQUAL "x86_64")
		list(APPEND flags --target=pe-x86-64)
	endif()

	set(object "${CMAKE_CURRENT_BINARY_DIR}/${target}-resources.obj")

	add_custom_command(OUTPUT "${object}"
		COMMAND "${CMAKE_RC_COMPILER}" -DSMOOTH_DLL -O coff ${flags} "${file}" -o "${object}"
		WORKING_DIRECTORY "${dir}"
		DEPENDS ${depends}
		COMMENT "Building resources for ${target}"
		VERBATIM)

	set_source_files_properties("${object}" PROPERTIES GENERATED ON EXTERNAL_OBJECT ON)
	target_sources(${target} PRIVATE "${object}")
endfunction()
