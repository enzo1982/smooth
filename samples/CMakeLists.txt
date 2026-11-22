# smooth samples
#
# Samples are created in samples/<folder> of the build tree, except with MSVC,
# where they are put next to smooth.dll.

function(smooth_add_sample target name dir)
	add_executable(${target} WIN32 ${ARGN})

	# V8 does not support PowerPC Macs.
	if(APPLE AND CMAKE_OSX_ARCHITECTURES AND target STREQUAL "v8test")
		set(archs ${CMAKE_OSX_ARCHITECTURES})
		list(REMOVE_ITEM archs ppc ppc64)
		set_target_properties(${target} PROPERTIES OSX_ARCHITECTURES "${archs}")
	endif()

	smooth_configure_target(${target})
	set_target_properties(${target} PROPERTIES OUTPUT_NAME ${name} FOLDER samples)

	if(NOT MSVC)
		set_target_properties(${target} PROPERTIES
			RUNTIME_OUTPUT_DIRECTORY "${CMAKE_CURRENT_BINARY_DIR}/${dir}")
	endif()
endfunction()

smooth_add_sample(beatclock beat beatclock
	beatclock/beat.cpp
	beatclock/options.cpp
	beatclock/time.cpp)
target_link_libraries(beatclock PRIVATE smooth)

# Uses the registry API directly
if(WIN32)
	target_link_libraries(beatclock PRIVATE advapi32)
endif()

# 'test' is a reserved target name in some versions of CMake.
smooth_add_sample(testapp test test test/test.cpp)
target_link_libraries(testapp PRIVATE smooth)

smooth_add_sample(testkey testkey testkey testkey/testkey.cpp)
target_link_libraries(testkey PRIVATE smooth)

smooth_add_sample(xultest xultest xul/xul+cxx xul/xul+cxx/xultest.cpp)
target_link_libraries(xultest PRIVATE smooth)

if(SMOOTH_BUILD_V8)
	smooth_add_sample(v8test v8test v8test v8test/v8test.cpp)
	target_link_libraries(v8test PRIVATE smooth-js smooth)
endif()

# The widget plugin sample is only built on request: --target widgettest
add_library(myactivearea SHARED EXCLUDE_FROM_ALL widgettest/widget/myactivearea.cpp)
smooth_configure_target(myactivearea)
target_compile_definitions(myactivearea PRIVATE SMOOTH_PLUGIN_DLL)
target_link_libraries(myactivearea PRIVATE smooth)

set_target_properties(myactivearea PROPERTIES PREFIX "" DEFINE_SYMBOL "" NO_SONAME ON FOLDER samples)

if(NOT MSVC)
	set(plugin_dir "${CMAKE_CURRENT_BINARY_DIR}/widgettest/widget")

	set_target_properties(myactivearea PROPERTIES
		RUNTIME_OUTPUT_DIRECTORY "${plugin_dir}"
		LIBRARY_OUTPUT_DIRECTORY "${plugin_dir}"
		ARCHIVE_OUTPUT_DIRECTORY "${plugin_dir}")

	if(WIN32)
		set_target_properties(myactivearea PROPERTIES IMPORT_PREFIX "lib" IMPORT_SUFFIX ".a")
	endif()
endif()

smooth_add_sample(widgettest widgettest widgettest widgettest/widgettest.cpp)
set_target_properties(widgettest PROPERTIES EXCLUDE_FROM_ALL ON)
target_link_libraries(widgettest PRIVATE myactivearea smooth)
