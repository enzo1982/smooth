# libcpuid

set(sources
	asm-bits.c
	cpuid_main.c
	libcpuid_util.c
	rdcpuid.c
	rdtsc.c
	recog_amd.c
	recog_arm.c
	recog_centaur.c
	recog_intel.c)

# Only for the C files, VERSION is a reserved word in MASM.
set_property(SOURCE ${sources} APPEND PROPERTY COMPILE_DEFINITIONS
	"VERSION=\"0.8.0\""
	LIBCPUID_DISABLE_DEPRECATED)

# Arm64EC defines the x64 macros, so libcpuid uses the x64 assembler code there.
if(MSVC AND (SMOOTH_ARCH STREQUAL "x86_64" OR SMOOTH_ARCH STREQUAL "arm64ec"))
	enable_language(ASM_MASM)
	list(APPEND sources masm-x64.asm)
endif()

smooth_add_bundled_library(libcpuid ${sources})

target_include_directories(libcpuid PRIVATE ${CMAKE_CURRENT_SOURCE_DIR})

if(NOT MSVC)
	target_compile_definitions(libcpuid PRIVATE HAVE_STDINT_H=1)

	if(SMOOTH_LINUX)
		target_compile_definitions(libcpuid PRIVATE _GNU_SOURCE)
	endif()
endif()
