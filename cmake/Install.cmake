# Installation. Windows builds are used directly from the output folders.

if(WIN32)
	return()
endif()

set(header_dirs smooth)

# Before CMake 3.13, targets can only be installed by the folder creating them,
# so the translator is installed by tools and smooth-js by libraries/v8.
if(SMOOTH_BUILD_V8)
	list(APPEND header_dirs smooth-js)
endif()

install(TARGETS smooth EXPORT smoothTargets
	LIBRARY  DESTINATION ${CMAKE_INSTALL_LIBDIR}
	INCLUDES DESTINATION ${CMAKE_INSTALL_INCLUDEDIR})

foreach(dir IN LISTS header_dirs)
	install(DIRECTORY include/${dir}
		DESTINATION ${CMAKE_INSTALL_INCLUDEDIR}
		FILE_PERMISSIONS OWNER_READ OWNER_WRITE GROUP_READ WORLD_READ
		DIRECTORY_PERMISSIONS OWNER_READ OWNER_WRITE OWNER_EXECUTE GROUP_READ GROUP_EXECUTE WORLD_READ WORLD_EXECUTE)
endforeach()

install(FILES include/smooth.h DESTINATION ${CMAKE_INSTALL_INCLUDEDIR})

# pkg-config file and CMake package for projects using smooth. Package.cmake
# creates the CMake package and sets the release version and RTTI setting.
if(SMOOTH_NO_RTTI)
	set(SMOOTH_PC_CFLAGS " -fno-rtti")
else()
	set(SMOOTH_PC_CFLAGS "")
endif()

# FreeBSD's pkgconf does not search lib/pkgconfig.
if(CMAKE_SYSTEM_NAME STREQUAL "FreeBSD")
	set(default libdata/pkgconfig)
else()
	set(default ${CMAKE_INSTALL_LIBDIR}/pkgconfig)
endif()

set(SMOOTH_INSTALL_PKGCONFIGDIR ${default}                           CACHE STRING "Folder for the pkg-config file")
set(SMOOTH_INSTALL_CMAKEDIR     ${CMAKE_INSTALL_LIBDIR}/cmake/smooth CACHE STRING "Folder for the CMake package")

set(SMOOTH_PC_PREFIX "${CMAKE_INSTALL_PREFIX}")

foreach(dir LIBDIR INCLUDEDIR)
	if(IS_ABSOLUTE "${CMAKE_INSTALL_${dir}}")
		set(SMOOTH_PC_${dir} "${CMAKE_INSTALL_${dir}}")
	else()
		set(SMOOTH_PC_${dir} "\${prefix}/${CMAKE_INSTALL_${dir}}")
	endif()
endforeach()

configure_file(cmake/smooth.pc.in "${PROJECT_BINARY_DIR}/smooth.pc" @ONLY)

install(FILES "${PROJECT_BINARY_DIR}/smooth.pc" DESTINATION ${SMOOTH_INSTALL_PKGCONFIGDIR})

install(EXPORT smoothTargets NAMESPACE smooth:: DESTINATION ${SMOOTH_INSTALL_CMAKEDIR})
install(FILES "${PROJECT_BINARY_DIR}/smoothConfig.cmake"
	      "${PROJECT_BINARY_DIR}/smoothConfigVersion.cmake"
	DESTINATION ${SMOOTH_INSTALL_CMAKEDIR})

# Update the linker cache, unless installing to a staging folder
set(run_ldconfig OFF)

if(SMOOTH_FREEDESKTOP AND NOT SMOOTH_SUNOS)
	set(run_ldconfig ON)

	install(CODE [[
		if("$ENV{DESTDIR}" STREQUAL "" AND EXISTS /sbin/ldconfig)
			execute_process(COMMAND /sbin/ldconfig RESULT_VARIABLE ignored ERROR_QUIET)
		endif()
	]])
endif()

# Uninstallation
configure_file(cmake/Uninstall.cmake.in "${PROJECT_BINARY_DIR}/Uninstall.cmake" @ONLY)

add_custom_target(uninstall
	COMMAND "${CMAKE_COMMAND}" -P "${PROJECT_BINARY_DIR}/Uninstall.cmake"
	VERBATIM)
