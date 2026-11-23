The smooth Class Library
====================================================================================================
[![Build Status](https://img.shields.io/github/actions/workflow/status/enzo1982/smooth/verify-build.yml?branch=master)](https://github.com/enzo1982/smooth/actions?query=workflow%3A%22Verify+build%22+branch%3Amaster) [![Last commit](https://img.shields.io/github/last-commit/enzo1982/smooth.svg)](https://github.com/enzo1982/smooth/commits/master) [![License](https://img.shields.io/github/license/enzo1982/smooth.svg)](https://github.com/enzo1982/smooth/blob/master/Copying)

_smooth_ is an object oriented C++ class library for Windows, macOS, Linux and most Unix-like operating systems. It provides basic functionality and platform support for applications and libraries.

Features provided by _smooth_ include:

- user interface API with various widgets
- simple to use multithreading API
- file and network IO interface
- completely transparent Unicode and software internationalization support
- a built-in MCP server for controlling applications with AI agents
- a libxml2 based XML parser


Supported platforms
-------------------

- Windows XP and later
- macOS 10.5 and later
- Linux
- FreeBSD, NetBSD and OpenBSD
- Solaris
- GNU Hurd
- Haiku


Installation
------------

_smooth_ is built using CMake 3.3 or later and is tested with versions up to 4.5.1.

### Linux, *BSD, Solaris, Hurd

The following packages must be installed in order to compile _smooth_:

- CMake and pkg-config
- libbz2 / libbzip2 development package
- libcurl development package
- libfribidi development package
- libgtk+3.0 development package
- libjpeg development package
- libxml2 development package
- libwayland, wayland-protocols, libxkbcommon and libdecor development packages

After installing these prerequisites, compile and install _smooth_ with:

    mkdir build && cd build
    cmake -DCMAKE_BUILD_TYPE=Release ..
    make -j8
    sudo make install

To uninstall, run `sudo make uninstall` in the build folder.

### macOS

Use the same commands. Building is supported on macOS 10.5.8 Leopard and later using the Xcode Command Line Tools and
CMake. To create universal binaries, set `CMAKE_OSX_ARCHITECTURES`, e.g. `-DCMAKE_OSX_ARCHITECTURES="x86_64;arm64"`,
or `"i386;x86_64;ppc"`.

### Windows with MinGW

MinGW builds need a native Windows CMake, not the MSYS or Cygwin version.

In a MinGW environment (x64, i686 or Arm64), use a separate build folder for each architecture:

    mkdir build-x64 && cd build-x64
    cmake -DCMAKE_BUILD_TYPE=Release ..
    make -j8

This creates `bin` and `lib` folders in the build folder. Add `-DSMOOTH_OUTPUT_DIR=..` to create them in the source
folder instead. You may also choose a different generator, e.g. `-G Ninja`.

### Windows with Visual Studio

    mkdir build-vs-x64
    cd build-vs-x64
    cmake -G "Visual Studio 17 2022" -A x64 ..
    cmake --build . --config Release

Visual Studio 2022 needs CMake 3.21 and 2026 needs 4.2. `-A` can be `x64`, `Win32`, `Arm64`, `Arm64EC` or `Arm`. The latter
needs an older SDK: `-A Arm,version=10.0.22621.0`. The solution for use in the IDE is created in the build folder. Output is
written to `[<platform>/]<configuration>`. Add `-DSMOOTH_OUTPUT_DIR=<folder>` to write the output to a different folder.

### Build types

- `Release`: optimized for size, stripped and without assertions
- `Debug`: debug information and the `DEBUG` macro
- none (the default): only your own `CFLAGS`, `CXXFLAGS` and `LDFLAGS`

### Options

Pass these as `-D<option>=<value>` when configuring:

- `SMOOTH_BUNDLED_<library>`: use the bundled (`ON`) or system (`OFF`) `LIBBZ2`, `LIBCPUID`, `LIBCURL`, `LIBFRIBIDI`,
  `LIBICONV`, `LIBJPEG`, `LIBPNG`, `LIBWEBP`, `LIBXML2` or `ZLIB`. libcpuid and libwebp are
  bundled by default on all systems, other libraries only on some.
- `SMOOTH_XLIB`, `SMOOTH_WAYLAND`: windowing systems to support. At least one is needed. When both are built, Wayland
  is preferred at runtime, which can be overridden with `--display:x11` or `--display:wayland`.
- `SMOOTH_BUILD_TOOLS`, `SMOOTH_BUILD_SAMPLES`: build the tools and samples (default `ON`)
- `SMOOTH_BUILD_V8`: build the smooth-js library (needs Python, default `OFF`)
- `SMOOTH_RTTI`, `SMOOTH_EXCEPTIONS`: keep RTTI and C++ exceptions enabled (default `OFF`). Projects deriving from
  smooth classes need to use the same RTTI setting.
- `SMOOTH_THREADS_TIMER`: use threads based instead of POSIX timers
- `SMOOTH_OUTPUT_DIR`: where to create the output folders

Additional targets are `smooth` (only the library) and `widgettest`.


Using smooth
------------

Include `smooth.h` wherever you use _smooth_. Additionally, include exactly one of these in a single source file of
your project:

- `smooth/main.h` in applications
- `smooth/dll.h` in shared libraries using _smooth_

On Unix-like systems, `make install` installs a CMake package and a pkg-config file, which provide the include path,
library and compiler flags (including `-fno-rtti` if _smooth_ was built without RTTI). With CMake, use:

    find_package(smooth 0.9 REQUIRED)
    target_link_libraries(myapp PRIVATE smooth::smooth)

With other build systems, use `pkg-config --cflags --libs smooth`. Set `CMAKE_PREFIX_PATH` or `PKG_CONFIG_PATH`
if _smooth_ is installed to a non-standard prefix.

On Windows, the build folder contains the CMake package. Pass it as `-Dsmooth_DIR=<smooth build folder>`. Without
CMake, add the `include` folder to your include path and link against the `smooth` library from the output folder.

The samples in the `samples` folder show how to get started with _smooth_.

See [AGENTS.md](AGENTS.md) for important notes and conventions.


License
-------

_smooth_ is Free Software and is made available under the terms of "The Artistic License, Version 2.0".


----------------------------------------------------------------------------------------------------
The official _smooth_ homepage: http://www.smooth-project.org/

robert.kausch@freac.org,<br/>
Robert Kausch
