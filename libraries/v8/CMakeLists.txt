# V8 JavaScript library (smooth-js)

find_program(SMOOTH_PYTHON NAMES python python3 python2 NO_CMAKE_FIND_ROOT_PATH)

if(NOT SMOOTH_PYTHON)
	message(FATAL_ERROR "Python is needed to build V8.")
endif()

### Generated sources ###

function(smooth_js2c name type)
	set(output "${CMAKE_CURRENT_BINARY_DIR}/${name}.cc")
	set(inputs)

	foreach(input IN LISTS ARGN)
		list(APPEND inputs "${CMAKE_CURRENT_SOURCE_DIR}/${input}")
	endforeach()

	# Not using python -B, which needs Python 2.6. macOS 10.5 comes with 2.5.
	add_custom_command(OUTPUT "${output}"
		COMMAND "${CMAKE_COMMAND}" -E env PYTHONDONTWRITEBYTECODE=1
			"${SMOOTH_PYTHON}" "${CMAKE_CURRENT_SOURCE_DIR}/js2c.py" "${output}" ${type} off ${inputs}
		DEPENDS ${inputs} js2c.py jsmin.py
		VERBATIM)
endfunction()

smooth_js2c(libraries CORE
	runtime.js
	v8natives.js
	array.js
	string.js
	uri.js
	math.js
	messages.js
	apinatives.js
	debug-debugger.js
	mirror-debugger.js
	liveedit-debugger.js
	date.js
	json.js
	regexp.js
	arraybuffer.js
	typedarray.js
	macros.py)

smooth_js2c(experimental-libraries EXPERIMENTAL
	symbol.js
	proxy.js
	collection.js
	object-observe.js
	generator.js
	array-iterator.js
	harmony-string.js
	harmony-array.js
	harmony-math.js
	macros.py)

### Source files ###

set(sources
	accessors.cc
	allocation.cc
	allocation-site-scopes.cc
	allocation-tracker.cc
	api.cc
	arguments.cc
	assembler.cc
	ast.cc
	atomicops_internals_x86_gcc.cc
	bignum.cc
	bignum-dtoa.cc
	bootstrapper.cc
	builtins.cc
	cached-powers.cc
	checks.cc
	codegen.cc
	code-stubs.cc
	code-stubs-hydrogen.cc
	compilation-cache.cc
	compiler.cc
	contexts.cc
	conversions.cc
	counters.cc
	cpu.cc
	cpu-profiler.cc
	data-flow.cc
	date.cc
	dateparser.cc
	debug.cc
	debug-agent.cc
	defaults.cc
	deoptimizer.cc
	disassembler.cc
	diy-fp.cc
	dtoa.cc
	elements.cc
	elements-kind.cc
	execution.cc
	${CMAKE_CURRENT_BINARY_DIR}/experimental-libraries.cc
	factory.cc
	fast-dtoa.cc
	fixed-dtoa.cc
	flags.cc
	frames.cc
	full-codegen.cc
	func-name-inferrer.cc
	gdb-jit.cc
	global-handles.cc
	handles.cc
	heap.cc
	heap-profiler.cc
	heap-snapshot-generator.cc
	hydrogen.cc
	hydrogen-bce.cc
	hydrogen-bch.cc
	hydrogen-canonicalize.cc
	hydrogen-check-elimination.cc
	hydrogen-dce.cc
	hydrogen-dehoist.cc
	hydrogen-environment-liveness.cc
	hydrogen-escape-analysis.cc
	hydrogen-gvn.cc
	hydrogen-infer-representation.cc
	hydrogen-infer-types.cc
	hydrogen-instructions.cc
	hydrogen-load-elimination.cc
	hydrogen-mark-deoptimize.cc
	hydrogen-mark-unreachable.cc
	hydrogen-minus-zero.cc
	hydrogen-osr.cc
	hydrogen-range-analysis.cc
	hydrogen-redundant-phi.cc
	hydrogen-removable-simulates.cc
	hydrogen-representation-changes.cc
	hydrogen-sce.cc
	hydrogen-uint32-analysis.cc
	ic.cc
	icu_util.cc
	incremental-marking.cc
	interface.cc
	interpreter-irregexp.cc
	isolate.cc
	jsregexp.cc
	${CMAKE_CURRENT_BINARY_DIR}/libraries.cc
	lithium.cc
	lithium-allocator.cc
	lithium-codegen.cc
	liveedit.cc
	log.cc
	log-utils.cc
	mark-compact.cc
	messages.cc
	objects.cc
	objects-printer.cc
	objects-visiting.cc
	once.cc
	optimizing-compiler-thread.cc
	parser.cc
	preparse-data.cc
	preparser.cc
	profile-generator.cc
	property.cc
	regexp-macro-assembler.cc
	regexp-macro-assembler-irregexp.cc
	regexp-stack.cc
	rewriter.cc
	runtime.cc
	runtime-profiler.cc
	safepoint-table.cc
	sampler.cc
	scanner.cc
	scanner-character-streams.cc
	scopeinfo.cc
	scopes.cc
	serialize.cc
	snapshot-common.cc
	snapshot-empty.cc
	spaces.cc
	store-buffer.cc
	string-search.cc
	string-stream.cc
	strtod.cc
	stub-cache.cc
	sweeper-thread.cc
	token.cc
	transitions.cc
	type-info.cc
	types.cc
	typing.cc
	unicode.cc
	utils.cc
	v8.cc
	v8-counters.cc
	v8conversions.cc
	v8threads.cc
	v8utils.cc
	variables.cc
	version.cc
	zone.cc)

if(WIN32)
	list(APPEND sources platform-win32.cc win32-math.cc)
else()
	if(SMOOTH_LINUX)
		list(APPEND sources platform-linux.cc)
	elseif(SMOOTH_FREEBSD)
		list(APPEND sources platform-freebsd.cc)
	elseif(SMOOTH_OPENBSD OR SMOOTH_NETBSD)
		list(APPEND sources platform-openbsd.cc)
	elseif(SMOOTH_SUNOS)
		list(APPEND sources platform-solaris.cc)
	elseif(APPLE)
		list(APPEND sources platform-macos.cc)
	elseif(SMOOTH_HAIKU)
		list(APPEND sources platform-haiku.cc)
	elseif(SMOOTH_GNU)
		list(APPEND sources platform-hurd.cc)
	else()
		message(FATAL_ERROR "V8 does not support ${CMAKE_SYSTEM_NAME}.")
	endif()

	list(APPEND sources platform-posix.cc)
endif()

if("x86" IN_LIST SMOOTH_ARCH)
	list(APPEND sources
		ia32/assembler-ia32.cc
		ia32/builtins-ia32.cc
		ia32/codegen-ia32.cc
		ia32/code-stubs-ia32.cc
		ia32/cpu-ia32.cc
		ia32/debug-ia32.cc
		ia32/deoptimizer-ia32.cc
		ia32/disasm-ia32.cc
		ia32/frames-ia32.cc
		ia32/full-codegen-ia32.cc
		ia32/ic-ia32.cc
		ia32/lithium-ia32.cc
		ia32/lithium-codegen-ia32.cc
		ia32/lithium-gap-resolver-ia32.cc
		ia32/macro-assembler-ia32.cc
		ia32/regexp-macro-assembler-ia32.cc
		ia32/simulator-ia32.cc
		ia32/stub-cache-ia32.cc)
endif()

if("x86_64" IN_LIST SMOOTH_ARCH)
	list(APPEND sources
		x64/assembler-x64.cc
		x64/builtins-x64.cc
		x64/codegen-x64.cc
		x64/code-stubs-x64.cc
		x64/cpu-x64.cc
		x64/debug-x64.cc
		x64/deoptimizer-x64.cc
		x64/disasm-x64.cc
		x64/frames-x64.cc
		x64/full-codegen-x64.cc
		x64/ic-x64.cc
		x64/lithium-x64.cc
		x64/lithium-codegen-x64.cc
		x64/lithium-gap-resolver-x64.cc
		x64/macro-assembler-x64.cc
		x64/regexp-macro-assembler-x64.cc
		x64/simulator-x64.cc
		x64/stub-cache-x64.cc)
endif()

# PowerPC uses the ARM simulator
if("arm" IN_LIST SMOOTH_ARCH OR (NOT APPLE AND SMOOTH_ARCH MATCHES "^ppc"))
	list(APPEND sources
		arm/assembler-arm.cc
		arm/builtins-arm.cc
		arm/codegen-arm.cc
		arm/code-stubs-arm.cc
		arm/constants-arm.cc
		arm/cpu-arm.cc
		arm/debug-arm.cc
		arm/deoptimizer-arm.cc
		arm/disasm-arm.cc
		arm/frames-arm.cc
		arm/full-codegen-arm.cc
		arm/ic-arm.cc
		arm/lithium-arm.cc
		arm/lithium-codegen-arm.cc
		arm/lithium-gap-resolver-arm.cc
		arm/macro-assembler-arm.cc
		arm/regexp-macro-assembler-arm.cc
		arm/simulator-arm.cc
		arm/stub-cache-arm.cc)
endif()

if("mips" IN_LIST SMOOTH_ARCH)
	list(APPEND sources
		mips/assembler-mips.cc
		mips/builtins-mips.cc
		mips/codegen-mips.cc
		mips/code-stubs-mips.cc
		mips/constants-mips.cc
		mips/cpu-mips.cc
		mips/debug-mips.cc
		mips/deoptimizer-mips.cc
		mips/disasm-mips.cc
		mips/frames-mips.cc
		mips/full-codegen-mips.cc
		mips/ic-mips.cc
		mips/lithium-mips.cc
		mips/lithium-codegen-mips.cc
		mips/lithium-gap-resolver-mips.cc
		mips/macro-assembler-mips.cc
		mips/regexp-macro-assembler-mips.cc
		mips/simulator-mips.cc
		mips/stub-cache-mips.cc)
endif()

list(APPEND sources
	extensions/externalize-string-extension.cc
	extensions/gc-extension.cc
	extensions/statistics-extension.cc
	platform/condition-variable.cc
	platform/mutex.cc
	platform/semaphore.cc
	platform/socket.cc
	platform/time.cc
	utils/random-number-generator.cc)

### Target ###

add_library(smooth-js SHARED ${sources})

# V8 does not support PowerPC Macs.
if(APPLE AND CMAKE_OSX_ARCHITECTURES)
	set(archs ${CMAKE_OSX_ARCHITECTURES})
	list(REMOVE_ITEM archs ppc ppc64)
	set_target_properties(smooth-js PROPERTIES OSX_ARCHITECTURES "${archs}")
endif()

smooth_configure_target(smooth-js DEFAULT_VISIBILITY)
smooth_configure_shared_library(smooth-js smooth-js)

target_include_directories(smooth-js PRIVATE ${CMAKE_CURRENT_SOURCE_DIR} ${CMAKE_CURRENT_SOURCE_DIR}/include)
target_compile_options(smooth-js PRIVATE -fpermissive)

if(WIN32)
	target_compile_options(smooth-js PRIVATE -Wno-unused-local-typedefs)
	target_link_libraries(smooth-js PRIVATE winmm ws2_32)
elseif(SMOOTH_LINUX)
	target_link_libraries(smooth-js PRIVATE ${SMOOTH_RT_LIBRARY})
elseif(SMOOTH_FREEBSD OR SMOOTH_OPENBSD)
	find_path(SMOOTH_EXECINFO_INCLUDE_DIR execinfo.h)
	find_library(SMOOTH_EXECINFO_LIBRARY execinfo)

	target_include_directories(smooth-js PRIVATE ${SMOOTH_EXECINFO_INCLUDE_DIR})
	target_link_libraries(smooth-js PRIVATE ${SMOOTH_EXECINFO_LIBRARY})
elseif(SMOOTH_SUNOS)
	target_compile_definitions(smooth-js PRIVATE __C99FEATURES__)
elseif(SMOOTH_HAIKU)
	target_compile_options(smooth-js PRIVATE -Wno-format)
endif()

if(SMOOTH_ARCH STREQUAL "arm")
	target_compile_options(smooth-js PRIVATE -march=armv5)
elseif(NOT APPLE AND SMOOTH_ARCH MATCHES "^ppc")
	target_compile_definitions(smooth-js PRIVATE V8_TARGET_ARCH_ARM)
endif()

if(NOT WIN32)
	install(TARGETS smooth-js LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR})
endif()
