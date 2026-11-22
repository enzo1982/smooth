# Generates code for the Wayland protocols used by smooth from the XML files
# installed by wayland-protocols. Protocols missing from older versions of
# wayland-protocols are taken from classes/backends/wayland/protocols.
#
# Sets SMOOTH_WAYLAND_PROTOCOL_DIR, SMOOTH_WAYLAND_PROTOCOL_HEADERS and
# SMOOTH_WAYLAND_PROTOCOL_SOURCES.

# Paths relative to the data folder of wayland-protocols
set(protocols
	stable/xdg-shell/xdg-shell.xml
	unstable/primary-selection/primary-selection-unstable-v1.xml
	staging/xdg-toplevel-icon/xdg-toplevel-icon-v1.xml
	stable/viewporter/viewporter.xml
	unstable/xdg-output/xdg-output-unstable-v1.xml
	staging/xdg-activation/xdg-activation-v1.xml
	unstable/text-input/text-input-unstable-v3.xml)

# wayland-scanner runs on the build machine, so it is located using plain
# pkg-config rather than the one for the target when cross compiling.
if(NOT SMOOTH_WAYLAND_SCANNER)
	execute_process(COMMAND pkg-config --variable=wayland_scanner wayland-scanner
			OUTPUT_VARIABLE scanner OUTPUT_STRIP_TRAILING_WHITESPACE ERROR_QUIET)

	if(NOT scanner)
		unset(scanner)
		find_program(scanner wayland-scanner NO_CMAKE_FIND_ROOT_PATH)
	endif()

	if(NOT scanner)
		message(FATAL_ERROR "wayland-scanner was not found. Install it or set SMOOTH_WAYLAND=OFF.")
	endif()

	set(SMOOTH_WAYLAND_SCANNER "${scanner}" CACHE FILEPATH "wayland-scanner program" FORCE)
endif()

execute_process(COMMAND ${PKG_CONFIG_EXECUTABLE} --variable=pkgdatadir wayland-protocols
		OUTPUT_VARIABLE protocols_dir OUTPUT_STRIP_TRAILING_WHITESPACE ERROR_QUIET)

set(SMOOTH_WAYLAND_PROTOCOL_DIR "${PROJECT_BINARY_DIR}/wayland-protocols")
set(SMOOTH_WAYLAND_PROTOCOL_HEADERS)
set(SMOOTH_WAYLAND_PROTOCOL_SOURCES)

file(MAKE_DIRECTORY "${SMOOTH_WAYLAND_PROTOCOL_DIR}")

foreach(protocol IN LISTS protocols)
	get_filename_component(name ${protocol} NAME_WE)

	set(xml "${protocols_dir}/${protocol}")

	if(NOT protocols_dir OR NOT EXISTS "${xml}")
		set(xml "${PROJECT_SOURCE_DIR}/classes/backends/wayland/protocols/${name}.xml")
	endif()

	if(NOT EXISTS "${xml}")
		message(FATAL_ERROR "Wayland protocol ${name} was not found. Please update wayland-protocols.")
	endif()

	set(header "${SMOOTH_WAYLAND_PROTOCOL_DIR}/${name}-client-protocol.h")
	set(source "${SMOOTH_WAYLAND_PROTOCOL_DIR}/${name}-protocol.c")

	add_custom_command(OUTPUT "${header}"
		COMMAND "${SMOOTH_WAYLAND_SCANNER}" client-header "${xml}" "${header}"
		DEPENDS "${xml}" VERBATIM)

	add_custom_command(OUTPUT "${source}"
		COMMAND "${SMOOTH_WAYLAND_SCANNER}" private-code "${xml}" "${source}"
		DEPENDS "${xml}" VERBATIM)

	list(APPEND SMOOTH_WAYLAND_PROTOCOL_HEADERS "${header}")
	list(APPEND SMOOTH_WAYLAND_PROTOCOL_SOURCES "${source}")
endforeach()
