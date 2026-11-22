# Build counter and code signing, for MinGW and Unix builds

if(MSVC)
	return()
endif()

# Count release builds in the BuildNumber file if countbuild is available.
#
# This needs a makefile generator. Post-build steps of Ninja run through a
# nested cmd.exe, which is not in the PATH of the fre:ac CDKs.
if(CMAKE_GENERATOR MATCHES "(MSYS|Unix|MinGW) Makefiles" AND CMAKE_BUILD_TYPE STREQUAL "Release")
	find_program(SMOOTH_COUNTBUILD countbuild)
	find_program(SMOOTH_SH sh)
	mark_as_advanced(SMOOTH_COUNTBUILD SMOOTH_SH)

	if(SMOOTH_COUNTBUILD AND SMOOTH_SH)
		add_custom_command(TARGET smooth POST_BUILD
			COMMAND "${CMAKE_COMMAND}"
				"-DSH=${SMOOTH_SH}"
				"-DCOUNTBUILD=${SMOOTH_COUNTBUILD}"
				"-DDIR=${PROJECT_SOURCE_DIR}"
				-P "${PROJECT_SOURCE_DIR}/cmake/CountBuild.cmake"
			VERBATIM)
	endif()
endif()

if(WIN32 AND SMOOTH_BUILD_TOOLS)
	set(files "$<TARGET_FILE:smooth>" "$<TARGET_FILE:translator>")

	if(SMOOTH_BUILD_V8)
		list(APPEND files "$<TARGET_FILE:smooth-js>")
	endif()

	add_custom_target(codesign
		COMMAND signtool sign -fd sha1 -tr http://timestamp.digicert.com -td sha1 ${files}
		COMMAND signtool sign -fd sha256 -tr http://timestamp.digicert.com -td sha256 -as ${files}
		VERBATIM)

	add_dependencies(codesign smooth translator)

	if(SMOOTH_BUILD_V8)
		add_dependencies(codesign smooth-js)
	endif()
endif()
