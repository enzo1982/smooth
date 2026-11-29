# The smooth library
#
# New source files are added to the lists in this file only. Dependencies are
# set up further below.

### Source files ###

set(sources
	classes/backends/backend.cpp
	classes/backends/platform.cpp
	classes/basic/object.cpp
	classes/basic/objecttype.cpp
	classes/basic/setup.cpp
	classes/errors/error.cpp
	classes/errors/success.cpp
	classes/errors/fs/endoffile.cpp
	classes/errors/fs/filenotfound.cpp
	classes/errors/misc/permissiondenied.cpp
	classes/files/directory.cpp
	classes/files/file.cpp
	classes/graphics/bitmap.cpp
	classes/graphics/color.cpp
	classes/graphics/font.cpp
	classes/graphics/surface.cpp
	classes/graphics/backends/bitmapbackend.cpp
	classes/graphics/backends/fontbackend.cpp
	classes/graphics/backends/surfacebackend.cpp
	classes/graphics/forms/rect.cpp
	classes/graphics/imageloader/imageloader.cpp
	classes/graphics/imageloader/jpeg.cpp
	classes/graphics/imageloader/pci.cpp
	classes/graphics/imageloader/png.cpp
	classes/graphics/imageloader/webp.cpp
	classes/graphics/modifiers/fontsize.cpp
	classes/graphics/modifiers/righttoleft.cpp
	classes/gui/application/application.cpp
	classes/gui/clipboard/clipboard.cpp
	classes/gui/clipboard/backends/clipboardbackend.cpp
	classes/gui/dialogs/colordlg.cpp
	classes/gui/dialogs/dialog.cpp
	classes/gui/dialogs/fontdlg.cpp
	classes/gui/dialogs/messagebox.cpp
	classes/gui/dialogs/splashscreen.cpp
	classes/gui/dialogs/tipodaydlg.cpp
	classes/gui/dialogs/directory/dirdlg.cpp
	classes/gui/dialogs/file/filedlg.cpp
	classes/gui/dialogs/icons/light.cpp
	classes/gui/widgets/layer.cpp
	classes/gui/widgets/widget.cpp
	classes/gui/widgets/basic/activearea.cpp
	classes/gui/widgets/basic/arrows.cpp
	classes/gui/widgets/basic/button.cpp
	classes/gui/widgets/basic/checkbox.cpp
	classes/gui/widgets/basic/client.cpp
	classes/gui/widgets/basic/divider.cpp
	classes/gui/widgets/basic/editbox.cpp
	classes/gui/widgets/basic/groupbox.cpp
	classes/gui/widgets/basic/hyperlink.cpp
	classes/gui/widgets/basic/image.cpp
	classes/gui/widgets/basic/multiedit.cpp
	classes/gui/widgets/basic/optionbox.cpp
	classes/gui/widgets/basic/progressbar.cpp
	classes/gui/widgets/basic/scrollbar.cpp
	classes/gui/widgets/basic/slider.cpp
	classes/gui/widgets/basic/statusbar.cpp
	classes/gui/widgets/basic/tabwidget.cpp
	classes/gui/widgets/basic/text.cpp
	classes/gui/widgets/basic/titlebar.cpp
	classes/gui/widgets/hotspot/hotspot.cpp
	classes/gui/widgets/hotspot/simplebutton.cpp
	classes/gui/widgets/multi/generic/container.cpp
	classes/gui/widgets/multi/generic/entry.cpp
	classes/gui/widgets/multi/image/imagebox.cpp
	classes/gui/widgets/multi/image/imageentry.cpp
	classes/gui/widgets/multi/list/combobox.cpp
	classes/gui/widgets/multi/list/list.cpp
	classes/gui/widgets/multi/list/listbox.cpp
	classes/gui/widgets/multi/list/listboxheader.cpp
	classes/gui/widgets/multi/list/listentry.cpp
	classes/gui/widgets/multi/list/listentryseparator.cpp
	classes/gui/widgets/multi/menu/menu.cpp
	classes/gui/widgets/multi/menu/menubar.cpp
	classes/gui/widgets/multi/menu/menubarentry.cpp
	classes/gui/widgets/multi/menu/menuentry.cpp
	classes/gui/widgets/multi/menu/micromenu.cpp
	classes/gui/widgets/multi/menu/popupmenu.cpp
	classes/gui/widgets/multi/menu/popupmenuentry.cpp
	classes/gui/widgets/multi/menu/popupmenuentrycheck.cpp
	classes/gui/widgets/multi/menu/popupmenuentryoption.cpp
	classes/gui/widgets/multi/tree/tree.cpp
	classes/gui/widgets/special/cursor.cpp
	classes/gui/widgets/special/dragcontrol.cpp
	classes/gui/widgets/special/droparea.cpp
	classes/gui/widgets/special/shortcut.cpp
	classes/gui/widgets/special/tooltip.cpp
	classes/gui/window/toolwindow.cpp
	classes/gui/window/window.cpp
	classes/gui/window/backends/windowbackend.cpp
	classes/i18n/language.cpp
	classes/i18n/locale.cpp
	classes/i18n/number.cpp
	classes/i18n/section.cpp
	classes/i18n/translator.cpp
	classes/i18n/translator_internal.cpp
	classes/i18n/unicode.cpp
	classes/input/keyboard.cpp
	classes/input/pointer.cpp
	classes/input/backends/pointerbackend.cpp
	classes/io/driver.cpp
	classes/io/filter.cpp
	classes/io/instream.cpp
	classes/io/outstream.cpp
	classes/io/stream.cpp
	classes/io/drivers/driver_ansi.cpp
	classes/io/drivers/driver_https.cpp
	classes/io/drivers/driver_memory.cpp
	classes/io/drivers/driver_posix.cpp
	classes/io/drivers/driver_socket.cpp
	classes/io/drivers/driver_socks4.cpp
	classes/io/drivers/driver_socks5.cpp
	classes/io/drivers/driver_zero.cpp
	classes/io/filters/filter_bzip2.cpp
	classes/io/filters/filter_xor.cpp
	classes/misc/args.cpp
	classes/misc/array.cpp
	classes/misc/binary.cpp
	classes/misc/config.cpp
	classes/misc/datetime.cpp
	classes/misc/math.cpp
	classes/misc/memory.cpp
	classes/misc/number.cpp
	classes/misc/string.cpp
	classes/misc/string_case.cpp
	classes/misc/encoding/base64.cpp
	classes/misc/encoding/urlencode.cpp
	classes/misc/hash/crc16.cpp
	classes/misc/hash/crc32.cpp
	classes/misc/hash/crc64.cpp
	classes/misc/hash/md5.cpp
	classes/misc/hash/sha1.cpp
	classes/misc/mcp/json.cpp
	classes/misc/mcp/server.cpp
	classes/misc/mcp/tools.cpp
	classes/net/protocols/file.cpp
	classes/net/protocols/http.cpp
	classes/net/protocols/protocol.cpp
	classes/system/console.cpp
	classes/system/cpu.cpp
	classes/system/dynamicloader.cpp
	classes/system/event.cpp
	classes/system/screen.cpp
	classes/system/system.cpp
	classes/system/timer.cpp
	classes/system/backends/eventbackend.cpp
	classes/system/backends/screenbackend.cpp
	classes/system/backends/timerbackend.cpp
	classes/threads/access.cpp
	classes/threads/mutex.cpp
	classes/threads/rwlock.cpp
	classes/threads/semaphore.cpp
	classes/threads/thread.cpp
	classes/threads/backends/mutexbackend.cpp
	classes/threads/backends/semaphorebackend.cpp
	classes/threads/backends/threadbackend.cpp
	classes/xml/attribute.cpp
	classes/xml/document.cpp
	classes/xml/node.cpp
	classes/xml/xul/box.cpp
	classes/xml/xul/button.cpp
	classes/xml/xul/description.cpp
	classes/xml/xul/label.cpp
	classes/xml/xul/menubar.cpp
	classes/xml/xul/popupmenu.cpp
	classes/xml/xul/renderer.cpp
	classes/xml/xul/textbox.cpp
	classes/xml/xul/widget.cpp
	classes/xml/xul/window.cpp
	misc/codecs.cpp
	misc/init.cpp
	misc/pciio.cpp)

if(WIN32)
	list(APPEND sources
		classes/backends/win32/backendwin32.cpp
		classes/graphics/imageloader/icon.cpp
		classes/gui/application/xulloader.cpp
		classes/gui/clipboard/backends/win32/clipboardwin32.cpp
		classes/gui/dialogs/directory/dirdlg_win32.cpp
		classes/gui/dialogs/file/filedlg_win32.cpp
		classes/gui/window/backends/gdi/droptarget.cpp
		classes/gui/window/backends/gdi/windowgdi.cpp
		classes/input/backends/win32/pointerwin32.cpp
		classes/io/drivers/driver_win32.cpp
		classes/system/backends/win32/eventwin32.cpp
		classes/system/backends/win32/screenwin32.cpp
		classes/system/backends/win32/timerwin32.cpp
		classes/threads/backends/win32/mutexwin32.cpp
		classes/threads/backends/win32/semaphorewin32.cpp
		classes/threads/backends/win32/threadwin32.cpp)

	# GDI, GDI+ and Direct2D graphics backends are selected at runtime.
	list(APPEND sources
		classes/graphics/backends/gdi/bitmapgdi.cpp
		classes/graphics/backends/gdi/fontgdi.cpp
		classes/graphics/backends/gdi/surfacegdi.cpp

		classes/backends/gdiplus/backendgdiplus.cpp
		classes/graphics/backends/gdiplus/bitmapgdiplus.cpp
		classes/graphics/backends/gdiplus/fontgdiplus.cpp
		classes/graphics/backends/gdiplus/surfacegdiplus.cpp

		classes/backends/direct2d/backenddirect2d.cpp
		classes/graphics/backends/direct2d/bitmapdirect2d.cpp
		classes/graphics/backends/direct2d/fontdirectwrite.cpp
		classes/graphics/backends/direct2d/surfacedirect2d.cpp)
elseif(APPLE)
	list(APPEND sources
		classes/backends/cocoa/backendcocoa.mm
		classes/graphics/backends/cocoa/bitmapcocoa.mm
		classes/graphics/backends/cocoa/fontcocoa.mm
		classes/graphics/backends/cocoa/surfacecocoa.mm
		classes/gui/clipboard/backends/cocoa/clipboardcocoa.mm
		classes/gui/dialogs/directory/dirdlg_cocoa.mm
		classes/gui/dialogs/file/filedlg_cocoa.mm
		classes/gui/widgets/multi/menu/menubar_cocoa.mm
		classes/gui/window/backends/cocoa/windowcocoa.mm
		classes/input/backends/cocoa/pointercocoa.mm
		classes/system/backends/cocoa/eventcocoa.mm
		classes/system/backends/cocoa/screencocoa.mm
		classes/system/backends/cocoa/timercocoa.mm)
elseif(SMOOTH_HAIKU)
	list(APPEND sources
		classes/backends/haiku/backendhaiku.cpp
		classes/graphics/backends/haiku/bitmaphaiku.cpp
		classes/graphics/backends/haiku/fonthaiku.cpp
		classes/graphics/backends/haiku/surfacehaiku.cpp
		classes/gui/clipboard/backends/haiku/clipboardhaiku.cpp
		classes/gui/dialogs/directory/dirdlg_haiku.cpp
		classes/gui/dialogs/file/filedlg_haiku.cpp
		classes/gui/window/backends/haiku/windowhaiku.cpp
		classes/input/backends/haiku/pointerhaiku.cpp
		classes/system/backends/haiku/eventhaiku.cpp
		classes/system/backends/haiku/screenhaiku.cpp
		classes/system/backends/haiku/timerhaiku.cpp)
else()
	list(APPEND sources
		classes/gui/dialogs/directory/dirdlg_gtk.cpp
		classes/gui/dialogs/file/filedlg_gtk.cpp)
endif()

# Desktop settings and Cairo fonts and surfaces are shared by the XLib and Wayland backends.
if(SMOOTH_CAIRO)
	list(APPEND sources
		classes/backends/freedesktop/desktopsettings.cpp
		classes/graphics/backends/cairo/fontcairo.cpp
		classes/graphics/backends/cairo/surfacecairobase.cpp)
endif()

if(SMOOTH_XLIB)
	list(APPEND sources
		classes/backends/xlib/backendxlib.cpp
		classes/graphics/backends/xlib/bitmapxlib.cpp
		classes/gui/clipboard/backends/xlib/clipboardxlib.cpp
		classes/gui/window/backends/xlib/windowxlib.cpp
		classes/input/backends/xlib/pointerxlib.cpp
		classes/system/backends/xlib/eventxlib.cpp
		classes/system/backends/xlib/screenxlib.cpp)

	if(SMOOTH_CAIRO)
		list(APPEND sources
			classes/graphics/backends/cairo/surfacecairoxlib.cpp)
	else()
		list(APPEND sources
			classes/graphics/backends/xlib/fontxlib.cpp
			classes/graphics/backends/xlib/surfacexlib.cpp)
	endif()
endif()

if(SMOOTH_FREEDESKTOP)
	find_package(PkgConfig REQUIRED)
endif()

if(SMOOTH_WAYLAND)
	include(cmake/WaylandProtocols.cmake)

	list(APPEND sources
		classes/backends/wayland/backendwayland.cpp
		${SMOOTH_WAYLAND_PROTOCOL_SOURCES}
		classes/graphics/backends/wayland/bitmapwayland.cpp
		classes/graphics/backends/wayland/surfacewayland.cpp
		classes/gui/clipboard/backends/wayland/clipboardwayland.cpp
		classes/gui/window/backends/wayland/windowwayland.cpp
		classes/input/backends/wayland/pointerwayland.cpp
		classes/system/backends/wayland/eventwayland.cpp
		classes/system/backends/wayland/screenwayland.cpp)
endif()

if(SMOOTH_FREEDESKTOP)
	if(SMOOTH_THREADS_TIMER)
		list(APPEND sources classes/system/backends/threads/timerthreads.cpp)
	else()
		list(APPEND sources classes/system/backends/posix/timerposix.cpp)
	endif()
endif()

if(NOT WIN32)
	list(APPEND sources
		classes/threads/backends/posix/mutexposix.cpp
		classes/threads/backends/posix/semaphoreposix.cpp)

	if(APPLE)
		list(APPEND sources classes/threads/backends/cocoa/threadcocoa.mm)
	else()
		list(APPEND sources classes/threads/backends/posix/threadposix.cpp)
	endif()
endif()

### Dependencies ###

set(support "${PROJECT_SOURCE_DIR}/include/support")

set(includes)
set(definitions)
set(options)
set(libs)

# The headers of the bundled libcpuid, libcurl and FriBidi are directly in
# include/support. Adding that folder for all files would hide the system's
# versions of these libraries when they are not bundled, so it is only used by
# the files needing them.
#
#   smooth_folder_options(<folder>... [INCLUDES ...] [DEFINES ...] [OPTIONS ...])
function(smooth_folder_options)
	cmake_parse_arguments(arg "" "" "INCLUDES;DEFINES;OPTIONS" ${ARGN})

	set(files)

	foreach(file IN LISTS sources)
		get_filename_component(dir "${file}" DIRECTORY)

		if(dir IN_LIST arg_UNPARSED_ARGUMENTS)
			list(APPEND files "${file}")
		endif()
	endforeach()

	if(files)
		smooth_source_options(FILES    ${files}
				      INCLUDES ${arg_INCLUDES}
				      DEFINES  ${arg_DEFINES}
				      OPTIONS  ${arg_OPTIONS})
	endif()
endfunction()

# smooth_find_library(<prefix> <header> <library name>...) finds a library
# without CMake find module and sets <prefix>_INCLUDE_DIR and <prefix>_LIBRARY.
macro(smooth_find_library prefix header)
	find_path(${prefix}_INCLUDE_DIR ${header})
	find_library(${prefix}_LIBRARY NAMES ${ARGN})

	if(NOT ${prefix}_INCLUDE_DIR OR NOT ${prefix}_LIBRARY)
		message(FATAL_ERROR "${ARGV2} was not found. Install it or use the bundled version.")
	endif()
endmacro()

# smooth_pkg(<prefix> <module>...) sets <prefix>_CFLAGS and <prefix>_LDFLAGS.
macro(smooth_pkg prefix)
	find_package(PkgConfig REQUIRED)
	pkg_check_modules(${prefix} REQUIRED ${ARGN})
endmacro()

# libbz2
if(SMOOTH_BUNDLED_LIBBZ2)
	list(APPEND includes ${support}/libbz2)
	list(APPEND libs libbz2)
else()
	find_package(BZip2 REQUIRED)
	list(APPEND includes ${BZIP2_INCLUDE_DIR})
	list(APPEND libs ${BZIP2_LIBRARIES})
endif()

# libcpuid
if(SMOOTH_BUNDLED_LIBCPUID)
	smooth_folder_options(classes/system INCLUDES ${support} DEFINES LIBCPUID_DISABLE_DEPRECATED)
	list(APPEND libs libcpuid)
else()
	smooth_find_library(SMOOTH_LIBCPUID libcpuid/libcpuid.h cpuid)
	list(APPEND includes ${SMOOTH_LIBCPUID_INCLUDE_DIR})
	list(APPEND libs ${SMOOTH_LIBCPUID_LIBRARY})
endif()

# libcurl
if(SMOOTH_BUNDLED_LIBCURL)
	smooth_folder_options(classes/net/protocols INCLUDES ${support} DEFINES CURL_STATICLIB)
	list(APPEND libs libcurl)

	if(WIN32)
		list(APPEND libs wldap32 crypt32 secur32 bcrypt)
	elseif(APPLE)
		list(APPEND libs "-framework Security" -lldap)
	endif()
else()
	find_package(CURL REQUIRED)
	list(APPEND includes ${CURL_INCLUDE_DIRS})
	list(APPEND libs ${CURL_LIBRARIES})
endif()

# FriBidi
if(SMOOTH_BUNDLED_LIBFRIBIDI)
	smooth_folder_options(classes/graphics/backends/cairo
			      classes/graphics/backends/gdi
			      classes/graphics/backends/xlib
			      classes/gui/widgets/special
			      classes/i18n
			      INCLUDES ${support} DEFINES FRIBIDI_LIB_STATIC)
	list(APPEND libs libfribidi)
else()
	smooth_find_library(SMOOTH_FRIBIDI fribidi/fribidi.h fribidi)
	list(APPEND includes ${SMOOTH_FRIBIDI_INCLUDE_DIR})
	list(APPEND libs ${SMOOTH_FRIBIDI_LIBRARY})
endif()

# libiconv. Part of the C library on some systems.
if(SMOOTH_BUNDLED_LIBICONV)
	list(APPEND includes ${support}/libiconv)
	list(APPEND libs libiconv)
else()
	find_path(SMOOTH_ICONV_INCLUDE_DIR iconv.h)
	find_library(SMOOTH_ICONV_LIBRARY NAMES iconv libiconv)

	if(SMOOTH_ICONV_INCLUDE_DIR)
		list(APPEND includes ${SMOOTH_ICONV_INCLUDE_DIR})
	endif()

	if(SMOOTH_ICONV_LIBRARY)
		list(APPEND libs ${SMOOTH_ICONV_LIBRARY})
	endif()
endif()

# libjpeg
if(SMOOTH_BUNDLED_LIBJPEG)
	list(APPEND includes ${support}/libjpeg)
	list(APPEND libs libjpeg)
else()
	find_package(JPEG REQUIRED)
	list(APPEND includes ${JPEG_INCLUDE_DIR})
	list(APPEND libs ${JPEG_LIBRARIES})
endif()

# libpng
if(SMOOTH_BUNDLED_LIBPNG)
	list(APPEND includes ${support}/libpng)
	list(APPEND libs libpng)
else()
	find_package(PNG REQUIRED)
	list(APPEND includes ${PNG_INCLUDE_DIRS})
	list(APPEND definitions ${PNG_DEFINITIONS})
	list(APPEND libs ${PNG_LIBRARIES})
endif()

# libwebp
if(SMOOTH_BUNDLED_LIBWEBP)
	list(APPEND includes ${support}/libwebp)
	list(APPEND libs libwebp)
else()
	smooth_pkg(SMOOTH_WEBP libwebp)
	list(APPEND options ${SMOOTH_WEBP_CFLAGS})
	list(APPEND libs ${SMOOTH_WEBP_LDFLAGS})
endif()

# libxml2
if(SMOOTH_BUNDLED_LIBXML2)
	list(APPEND includes ${support}/libxml2)
	list(APPEND definitions LIBXML_STATIC)
	list(APPEND libs libxml2)
else()
	find_package(LibXml2 REQUIRED)
	list(APPEND includes ${LIBXML2_INCLUDE_DIR})
	list(APPEND options ${LIBXML2_DEFINITIONS})
	list(APPEND libs ${LIBXML2_LIBRARIES})
endif()

# zlib
if(SMOOTH_BUNDLED_ZLIB)
	list(APPEND libs libz)
else()
	find_package(ZLIB REQUIRED)
	list(APPEND libs ${ZLIB_LIBRARIES})
endif()

# System libraries
if(WIN32)
	list(APPEND libs gdiplus imm32 msimg32 ole32 uuid ws2_32)

	if(MSVC)
		# CMake only links kernel32 and user32 by default for 32 bit ARM.
		list(APPEND libs dxguid advapi32 comdlg32 gdi32 shell32)
	endif()
elseif(APPLE)
	list(APPEND libs "-framework Carbon" "-framework Cocoa")
elseif(SMOOTH_HAIKU)
	list(APPEND libs -lbe -ltracker -lnetwork)
else()
	# POSIX timers are in librt with older C libraries.
	find_library(SMOOTH_RT_LIBRARY rt)
	mark_as_advanced(SMOOTH_RT_LIBRARY)

	if(SMOOTH_RT_LIBRARY)
		list(APPEND libs ${SMOOTH_RT_LIBRARY})
	endif()

	if(SMOOTH_XLIB)
		smooth_pkg(SMOOTH_GTK gtk+-x11-3.0 x11)
		list(APPEND definitions SMOOTH_GTK_X11)
	else()
		smooth_pkg(SMOOTH_GTK gtk+-3.0)
	endif()

	list(APPEND options ${SMOOTH_GTK_CFLAGS})
	list(APPEND libs ${SMOOTH_GTK_LDFLAGS})

	if(SMOOTH_CAIRO)
		smooth_pkg(SMOOTH_CAIRO_PC pangocairo cairo)
	else()
		smooth_pkg(SMOOTH_CAIRO_PC xft)
	endif()

	list(APPEND options ${SMOOTH_CAIRO_PC_CFLAGS})
	list(APPEND libs ${SMOOTH_CAIRO_PC_LDFLAGS})

	if(SMOOTH_WAYLAND)
		smooth_pkg(SMOOTH_WAYLAND_PC wayland-client wayland-cursor xkbcommon libdecor-0)

		list(APPEND includes ${SMOOTH_WAYLAND_PROTOCOL_DIR})
		list(APPEND options ${SMOOTH_WAYLAND_PC_CFLAGS})
		list(APPEND libs ${SMOOTH_WAYLAND_PC_LDFLAGS})
	endif()
endif()

# Encoders and hashes are optimized for speed in release builds.
if(NOT MSVC)
	if(CMAKE_BUILD_TYPE STREQUAL "Release" AND NOT CMAKE_CONFIGURATION_TYPES)
		smooth_folder_options(classes/misc/encoding classes/misc/hash OPTIONS -O3)
	elseif(CMAKE_CONFIGURATION_TYPES AND NOT CMAKE_VERSION VERSION_LESS 3.8)
		# Source file flags support generator expressions since CMake 3.8.
		smooth_folder_options(classes/misc/encoding classes/misc/hash OPTIONS "$<$<CONFIG:Release>:-O3>")
	endif()
endif()

### Target ###

set(extra_sources ${SMOOTH_WAYLAND_PROTOCOL_HEADERS})

if(MSVC)
	# Debugger visualizers and, for browsing in the IDE, the public and private headers
	file(GLOB_RECURSE headers RELATIVE "${PROJECT_SOURCE_DIR}"
		"${PROJECT_SOURCE_DIR}/include/smooth/*.h"
		"${PROJECT_SOURCE_DIR}/classes/*.h")
	list(APPEND extra_sources resources/smooth.natvis include/smooth.h ${headers})

	# Show the folder structure in the IDE
	foreach(file IN LISTS sources extra_sources)
		get_filename_component(group "${file}" DIRECTORY)
		string(REPLACE "/" "\\" group "${group}")
		source_group("${group}" FILES "${file}")
	endforeach()
endif()

add_library(smooth SHARED ${sources} ${extra_sources})

if(WIN32)
	smooth_add_resources(smooth resources/resources.rc
			     resources/binary/icon.ico
			     include/smooth/resources.h)
endif()

smooth_configure_target(smooth)
smooth_configure_shared_library(smooth smooth)

target_include_directories(smooth PRIVATE ${includes})

# For projects using smooth from the build folder
target_include_directories(smooth INTERFACE $<BUILD_INTERFACE:${PROJECT_SOURCE_DIR}/include>)
target_compile_definitions(smooth PRIVATE SMOOTH_DLL ${definitions})
target_compile_options(smooth PRIVATE ${options})

if(MSVC)
	target_compile_options(smooth PRIVATE /W1)
elseif(WIN32)
	smooth_link_flags(smooth -Wl,--kill-at)
endif()

target_link_libraries(smooth PRIVATE ${libs})
