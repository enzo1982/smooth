# Notes for contributors and agents

Build instructions and options are in [Readme.md](Readme.md). This file describes conventions to follow when working on
the _smooth_ code base.


Language subset
---------------

_smooth_ is built with RTTI and C++ exceptions disabled by default (see `cmake/BuildFlags.cmake`) and still supports old
toolchains such as Xcode 3 on macOS 10.5. Therefore:

- Do not use the C++ standard library (`std::`), `auto`, `nullptr`, `static_cast`, `dynamic_cast`, `throw` or other
  C++11 and later features.
- Use smooth's own types and helpers instead: `Int`, `Short`, `Bool`, `String`, `Void`, `Array<>`, `NIL`,
  `True`/`False` and the `foreach` macro.
- Report errors through return values: `Success()`, `Error()` or values like `MessageProcessed`.
- Check object types with `object->GetObjectType() == Class::classID` rather than `dynamic_cast`.


Code style
----------

- Every file starts with the license header used in existing files ("The Artistic License, Version 2.0").
- Header guards are named `H_OBJSMOOTH_<NAME>`.
- Indent with tabs and align declarations in columns like the surrounding code.
- Group class members using the access labels `accessors:`, `signals:`, `slots:` and `callbacks:` (macros for
  `public`) where appropriate.
- Fully qualify definitions in `.cpp` files using the `S::` namespace alias, e.g.
  `S::GUI::Button::Button(...)`.
- Mark classes exported from the library with `SMOOTHAPI`.
- Connect events with signals and slots, e.g. `onChangeSize.Connect(&Button::OnChangeSize, this)`.
- Pass user-visible strings through `I18n::Translator::defaultTranslator->TranslateString("...")`.


Project structure
-----------------

- Public headers are in `include/smooth`, implementations and private headers in `classes`.
- Source files are listed explicitly in `cmake/SmoothLibrary.cmake`, with platform-specific files added
  conditionally. New files must be added there.
- Platform-specific code lives in `backends/<platform>` folders (e.g. `win32`, `xlib`, `wayland`, `cocoa`, `haiku`,
  `gdi`, `gdiplus`, `direct2d`). Backends register themselves through factory functions, e.g.
  `Backend::AddBackend(&CreateBackendWin32)`. Keep platform-specific code in the matching backend, and update all
  implementations when changing a backend interface.
- Third-party libraries in `libraries` are upstream code. Do not restyle or refactor them; upgrade them as a whole.


Objects and type IDs
--------------------

- Classes deriving from `smooth::Object` that define their own `classID` (via `Object::RequestClassID()`) must set
  `type = classID` in their constructors and override `IsTypeCompatible` to return `True` for the IDs of their base
  classes, e.g.:

      Bool ListEntry::IsTypeCompatible(Short compType) const
      {
          if (compType == Entry::classID) return True;
          else                            return Entry::IsTypeCompatible(compType);
      }

  Otherwise checks like `object->GetObjectType() == Entry::classID` will fail for derived objects.
- Classes that implement `IsTypeCompatible` must take care of being removed from their containers on destruction.


Deleting objects
----------------

Always delete smooth objects with `Object::DeleteObject(object)`, never with the C++ `delete` operator. This includes
child widgets created in a widget's constructor, which are deleted in its destructor.

An object may call callbacks that in turn want to delete the calling object. If it was deleted immediately, the
callback would return into a deleted instance. `DeleteObject` therefore deletes the object immediately only if none of
its member functions are active. Otherwise it marks the object as deletable and the cleanup thread deletes it once it
is no longer in use.

Mark an object as in use with `EnterProtectedRegion()` and `LeaveProtectedRegion()`, at least when entering and leaving
its `Process` and `Paint` methods.


Threads
-------

Use the primitives in `include/smooth/threads` (`Mutex`, `RWLock`, `Semaphore`, `Access`) for synchronization. Shared
containers are locked explicitly, e.g. `widgets.LockForRead()` or `widgets.LockForWrite()` followed by
`widgets.Unlock()`. Make sure every lock is released on all return paths.


Writing widgets
---------------

- Use `Widget::GetRealPosition()` (and `GetRealSize()`) instead of calculating a widget's position yourself.
- Standard methods return these values in exceptional cases:

  | Method         | not registered | not visible | not active |
  |----------------|----------------|-------------|------------|
  | `Paint()`      | `Error`        | `Success`   | n/a        |
  | `Process()`    | `Error`        | `Success`   | `Success`  |
  | `Show()`       | `Success`      | `Success`   | `Success`  |
  | `Hide()`       | `Success`      | `Success`   | `Success`  |
  | `Activate()`   | `Success`      | `Success`   | `Success`  |
  | `Deactivate()` | `Success`      | `Success`   | `Success`  |


Verifying changes
-----------------

There is no unit test suite. CI builds on Linux, macOS and Windows (MinGW with Ninja). Verify changes by building:

    cmake -S . -B build
    cmake --build build --parallel

For GUI changes, also run the `widgettest` sample (`samples/widgettest`) and check the affected widgets.

Any smooth application, including the samples, can be controlled through MCP by starting it with `--mcp:stdio`.
Agents can use this to check GUI changes themselves: list windows, inspect the widget tree, click widgets, send keys
and take screenshots. The MCP server is implemented in `classes/misc/mcp`; when adding new widget types or widget
state, consider updating the widget information and tools in `classes/misc/mcp/tools.cpp`.


ChangeLog and commits
---------------------

- Add user-facing changes to `ChangeLog` under the current version. Group entries by kind (features, fixes, library
  upgrades). Fixes in specific files use the form `- file.cpp<tabs>- fixed ...`; library upgrades use
  `- upgraded <library> to version <version>`.
- Commit messages are a single sentence in the imperative mood, ending with a period, e.g.
  "Add support for building for Arm64EC."


Versions
--------

`include/smooth/version.h` defines two version numbers: `SMOOTH_VERSION` is the release version (e.g. `0.9.11`) and
`SMOOTH_APIVERSION` identifies the API generation (e.g. `0.9.0`). Both are available at runtime via
`System::System::GetVersionString()` and `System::System::GetAPIVersion()`.
