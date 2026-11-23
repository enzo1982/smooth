# Notes for contributors and agents

Build instructions and options are in [Readme.md](Readme.md). This file describes conventions to follow when working on
the _smooth_ code base.


Objects and type IDs
--------------------

- Classes deriving from `smooth::Object` that define their own `classID` (via `Object::RequestClassID()`) must also
  override `IsTypeCompatible` to return `True` for the IDs of their base classes, e.g.:

      Bool ListEntry::IsTypeCompatible(Short compType) const
      {
          if (compType == Entry::classID) return True;
          else                            return Entry::IsTypeCompatible(compType);
      }

  Otherwise checks like `object->GetObjectType() == Entry::classID` will fail for derived objects.
- Classes that implement `IsTypeCompatible` must take care of being removed from their containers on destruction.


Deleting objects
----------------

Always delete smooth objects with `Object::DeleteObject(object)`, never with the C++ `delete` operator.

An object may call callbacks that in turn want to delete the calling object. If it was deleted immediately, the
callback would return into a deleted instance. `DeleteObject` therefore deletes the object immediately only if none of
its member functions are active. Otherwise it marks the object as deletable and the cleanup thread deletes it once it
is no longer in use.

Mark an object as in use with `EnterProtectedRegion()` and `LeaveProtectedRegion()`, at least when entering and leaving
its `Process` and `Paint` methods.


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


Versions
--------

`include/smooth/version.h` defines two version numbers: `SMOOTH_VERSION` is the release version (e.g. `0.9.11`) and
`SMOOTH_APIVERSION` identifies the API generation (e.g. `0.9.0`). Both are available at runtime via `System::System::GetVersionString()`
and `System::System::GetAPIVersion()`.
