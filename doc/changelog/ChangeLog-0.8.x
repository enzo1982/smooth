ChangeLog for smooth

19.11.17 17:34 - smooth alpha 0.8.73.0

- surfacecocoa.mm	- fix hangs on macOS 10.11 El Capitan
- fontbackend.cpp	- cache computed text extents
- window.cpp		- added handleSystemMessage callback
- windowgdi.cpp		- don't update coordinates for minimized windows
- windowcocoa.mm	- added support for SetProgressIndicator()
- system.cpp		- added GetResourcesDirectory() method
- mutex.cpp		- added TryLock() method
			- added scoped locker class Lock
			- changed the return type of lock methods to Bool
- semaphore.cpp		- added TryWait() method
			- added scoped locker class Wait
			- changed the return type of lock methods to Bool
- rwlock.cpp		- added scoped locker classes LockForRead/LockForWrite
			- changed the return type of lock methods to Bool
- jpeg.cpp		- avoid temporary files when reading JPEG data from memory
			- check for JPEG signature before trying to open files
- png.cpp		- check for PNG signature before trying to open files
- crc32.cpp		- added method to calculate CRC on plain UnsignedByte * buffers
- crc64.cpp		- added Hash::CRC64 class to calculate 64 bit CRCs
- string.cpp		- added ComputeCRC64() method
- datetime.cpp		- reworked DateTime interface and implementation
- http.cpp		- use libcurl for HTTP transport
			- added support for HTTPS
- listentry.cpp		- added static member: tabDelimiter, use it to delimit list entry tabs
			- tab delimiter changed from horizontal to vertical tab character
- cursor.cpp		- performance improvements
- tipodaydlg.cpp	- tips can now be marked and copied

- ported to Haiku OS
- removed support for QNX
- upgraded libjpeg to version 9b
- upgraded libpng to version 1.6.34
- upgraded libxml2 to version 2.9.7
- upgraded zlib to version 1.2.11

22.11.15 22:34 - smooth alpha 0.8.72.0

- widget.cpp		- added mouse jitter tolerance to tooltip code
			- cache results of GetRealPosition and GetRealSize to improve performance
			- fixed context menu placement at screen edges
- pointer.cpp		- moved system dependent code to backends
- window.cpp		- method Stay() renamed WaitUntilClosed()
			- WaitUntilClosed() no longer sets the WF_MODAL flag
			- added SetProgressIndicator() method to control taskbar progress indicator
			- fixed restoring after maximized window was minimized
- windowgdi.cpp		- fixed handling of modal windows on Windows
			- fixed maximized window glitches on Windows 8 and 10
			- use asynchronous versions of ShowWindow and SetWindowPos to prevent artifacts
- windowxlib.cpp	- added drag & drop support
			- added international language input support
- system.cpp		- added Reboot() and Shutdown() methods
- surfacegdi.cpp	- added native Gradient() implementation
- surfacegdiplus.cpp	- added native Gradient() implementation
- titlebar.cpp		- do not close main windows when pressing escape
			- allow dragging windows from maximized state
			- use a flat titlebar style on Windows 8.x and 10
- image.cpp		- cache scaled version of bitmap for display
- list.cpp		- allow setting marked state when adding new text entries
- listbox.cpp		- added methods to control scroll position
- file.cpp		- added support for moving/deleting files with read-only attribute
- instream.cpp		- removed support for PDP byte order
			- method InputNumberPBD renamed InputBits
- outstream.cpp		- removed support for PDP byte order
			- method OutputNumberPBD renamed OutputBits
- translator.cpp	- added Afrikaans, Serbian (Cyrillic) and Cantonese (Hong Kong) language support
- cursor.cpp		- fixed CJK input method editor appearing offset in Windows Vista/7/8 default designs
			- added support for Ctrl+Ins, Shift+Ins and Shift+Del shortcuts
- urlencode.cpp		- new class: URLEncode, handles URL (percent) encoding/decoding
- config.cpp		- added copy constructor for copying Configuration objects
- document.cpp		- added copy constructor for copying XML document objects

- fixed blurry GUI on Windows with high resolution displays
- reworked build system to support VPATH builds
- reworked hash function API to allow stream processing
- removed unused multiple document interface (MDI) code
- removed CharsetDetector class
- removed support for Windows 9x/ME and NT 4.0
- allow building on PowerPC
- ported to Cocoa
- upgraded V8 to version 3.22.24.21
- upgraded libcpuid to version 0.2.1
- upgraded libjpeg to version 9a
- upgraded libpng to version 1.6.19
- upgraded libxml2 to version 2.9.2
- upgraded fribidi2 to version 0.19.7

15.06.13 14:48 - smooth alpha 0.8.71.0

- window.cpp		- renamed doQuit to doClose
			- removed onPeek
			- removed support for the WF_SYSTEMMODAL and WF_APPTOPMOST flags
- listbox.cpp		- show partially visible entries again
- listentry.cpp		- entries in a subordinate list now respect the outer lists columns
- combobox.cpp		- improved drop-down list size adjustment
- number.cpp		- fixed floating point number -> string conversion
			- fixed integer -> string conversion
- pointer.cpp		- new class: Pointer, replaces class Input and parts of LiSA library
- keyboard.cpp		- new class: Keyboard, represents keyboard state
- widget.cpp		- new function: GetVisibleArea(), returns the area of the widget that is actually visible (considering clipping through containers)
			- new attribute: independent, makes a widget independent of its container
			- made textSize attribute protected and added getter methods
- string.cpp		- new function: Explode(), splits a string at a delimiter
			- new function: Implode(), concatenates strings from an array
			- new function: Contains(), true if the string contains another one
- stringcase.cpp 	- case conversion functions are now generated from UnicodeData.txt
			- added title case conversion function
- translator.cpp	- new function: SelectUserDefaultLang(), selects the best fit language available
			- added support for translation contexts
- imagereader.cpp 	- added support for JPEG and PNG images
- titlebar.cpp		- pressing the escape key now closes the active window
- imagebox.cpp		- new widget: a box containing selectable images
- sha1.cpp		- new class: SHA1, implements the SHA-1 hash algorithm
- math.cpp		- fixed rounding of negative values
- cursor.cpp		- fixed support for right-to-left scripts
			- fixed text selection issues
			- added default context menu
			- added undo and redo support
- cpu.cpp		- added CPUID support
- fontgdi.cpp		- added support for font scaling
- fontcairo.cpp		- fixed a ressource leak
- surfacegdi.cpp	- now using clipping instead of buffering to speed up drawing
- surfacecairo.cpp	- now using clipping instead of buffering to speed up drawing
- colordlg.cpp		- fixed color selection dialog
- tipodaydlg.cpp	- made dialog width adjust to button size
- charsetdetector.cpp	- new class: CharsetDetector, detects the character set of a string
- mutexwin32.cpp	- now using critical sections instead of Win32 mutexes
- access.cpp		- new class: functions for threads save variable access
- clipboard.cpp		- new class: Clipboard, implements clipboard support
- timerposix.cpp	- new class: TimerPOSIX, POSIX timer backend
- document.cpp		- added support for parsing CDATA nodes
			- fixed Unicode filename support
- messagebox.cpp	- replaced Windows message box defines with own constants
- screen.cpp		- new class: Screen, replaces MultiMonitor

- removed TreeView widget (use ListBox instead)
- removed SDL backends
- removed LiSA library
- added support for path names exceeding MAX_PATH
- fixed implementation of callback signals
- fixed implementation of Array<>
- fixed file IO problems on Windows 9x with Unicows
- updated Translator utility to support template files
- improved international language support
- removed Extended<> template
- removed Pointer<> template
- improved Linux support
- ported to FreeBSD, OpenBSD, NetBSD, Solaris, Mac OS X, QNX and Hurd
- upgraded libbzip2 to version 1.0.6
- upgraded fribidi2 to version 0.19.5
- upgraded libiconv to version 1.14
- upgraded libxml2 to version 2.9.1

22.03.08 11:25 - smooth alpha 0.8.70.0

- string.cpp		- fixed string conversion when inEncoding == outEncoding
			- new function: Trim, strips whitespaces from both ends of a string
- config.cpp		- configuration is no longer automatically saved
- widget.cpp		- added a universal context menu framework
			- tooltips are no longer displayed if the containing window is inactive
- window.cpp		- removed support for context menus
			- removed signal onResize (using Widget::onChangeSize instead)
			- fixed display of a black window when part of it is outside the working area
- system.cpp		- new function: GetAPIVersion()
			- new functions to retrieve system folder locations
- listentry.cpp		- ListEntries can now be displayed inactive
- protocol.cpp		- new class: Protocol, base class for network protocol implementation
- file.cpp		- new class: File, implementation of the file:// protocol
- http.cpp		- new class: HTTP, HTTP protocol implementation
- scrollbar.cpp		- changed scrollbar behaviour to be more Windows-like
- surfacecairo.cpp	- added support for Cairo surfaces
- semaphore.cpp		- added support for initializing semaphores with a maximum value
- rwlock.cpp		- new class: RWLock, implements a simple read/write lock based on Mutex and Semaphore
- md5.cpp		- new class: MD5, implements the message digest algorithm
- number.cpp		- new class: Number, implements string to number conversions
- treeview.cpp		- new class: TreeView, container for Tree entries
- tree.cpp		- new class: Tree, implements Tree entries for Lists

- completely new and improved Array<t> implementation
- new template class: Iterator<t>, iterator for arrays of type Array<t>
- added missing operator =() to signal classes
- applications now check the smooth API version instead of the release number for compatibility
- added support for network files and directories
- fixed grayscaled icons display in iconbars
- added foreach macro

- improved Linux support
- improved Winelib support

21.02.07 16:41 - smooth alpha 0.8.69.2

- windowgdi.cpp		- Windows can now be minimized using the task bar button

- some bug fixes

06.02.07 13:18 - smooth alpha 0.8.69.1

- list.cpp		- Speed optimizations
- buffer.cpp		- Fixed problems when using const Buffer<>
- icon.cpp		- Added an image loader for Windows icon resources
- widget.cpp		- Renamed RegisterObject to Add
			- Renamed UnregisterObject to Remove
- application.cpp	- Moved main loop to Application

- simplified Array<> API
- converted project to MSVC 8.0
- lots of fixes for non latin Windows 9x/ME

22.12.06 16:04 - smooth alpha 0.8.69.0

- bitmap.cpp		- Added a method for inverting the colors of a bitmap
- popupmenu.cpp		- Added support for images in popup menu entries
- slider.cpp		- Added support for changing the slider grip size

- added multi monitor support
- made compatible with big window frames
- fixed nonblocking function calls support
- lots of bug fixes

18.06.06 15:10 - smooth aplha 0.8.68.0

- shortcut.cpp		- Added support for menu shortcuts
- buffer.cpp		- Added Base 64 encoder and decoder
- memory.cpp		- New class for memory management to prevent bad memory frees using Buffer
- driver_https.cpp	- Added an IO driver for HTTPS proxy connections

- some smaller bug fixes

29.03.06 13:23 - smooth alpha 0.8.67.0

- listentry.cpp		- ListEntries are now Widgets
- list.cpp		- List now derives from Container
			- changed the way entries are handled
- dirdlg.cpp		- allow to set the initially selected directory with SetDirName
			- the new style directory selection dialog is used if available
- error.cpp		- added error classes
- object.cpp		- new function: ToString()
- widget.cpp		- all widgets can have tooltips now
			- implemented a universal Process(...) method to replace most others
- surface.cpp		- fixed frames being painted too large
- editbox.cpp		- fixed copying text to clipboard (now using GlobalAlloc instead of new)
			- allowed copying from inactive editboxes
- checkbox.cpp		- replaced SM_CHECKCHECKBOXES with a static signal
- optionbox.cpp		- replaced SM_CHECKOPTIONBOXES with a static signal
- textbox.cpp		- new class: XUL::TextBox
- box.cpp		- new class: XUL::Box; implements <box/>, <hbox/> and <vbox/>
- groupbox.cpp		- GroupBoxes are now Layers
- editbox.cpp		- removed multi line support
			- now using Cursor widget
- multiedit.cpp		- new class: MultiEdit; implements a multi line edit box
- console.cpp		- new class: System::Console; implements a simple console API
- string.cpp		- added method: Find(String); returns the position of the given string (or -1)
			- added methods: ToLower(), ToUpper()
			- added native support for UTF-16BE encoding
			- simplified iconv usage (with great speedups)
- color.cpp		- new class: Color; replaces old color.cpp
- array.cpp		- some optimizations to increase speed
			- code cleaned up
- dynamicloader.cpp	- new class: DynamicLoader; dynamic module loader
- hotspot.cpp		- new class: Hotspot; simple widget to handle user action
- scrollbar.cpp 	- improved scrolling with mouse wheel

- added a class for smart pointers
- added a class for nonblocking function calls
- removed useless tree widget implementation (will be replaced by a new one later)
- improved XUL support
- simplified XML API
- replaced "smooth Test" with a more serious test application
- replaced IOLib with a native smooth IO interface
- replaced the old Container system with a new "every widget is a container" system
- cleaned most code, reduced codesize (source and binary)

- removed shlobjmini.h
- removed support for MinGW 1.x
- replaced fribidi with fribidi2
- upgrade to libXML2 version 2.6.22
- moved to the xmlTextReader and xmlTextWriter APIs of libxml
- now using precompiled headers in the build process

09.01.05 14:00 - smooth alpha 0.8.66.0

- object.cpp		- incorporated object manager functionality into Object
- window.cpp		- fixed a possible crash on window close
- widget.cpp		- added attributes from former ObjectProperties
			- only widgets can be registered at container objects now
- xulloader.cpp		- added a XUL loader that can be executed via rundll32
- button.cpp		- new class: XUL::Button
- label.cpp		- new class: XUL::Label
- description.cpp 	- new class: XUL::Description
- args.cpp		- new class: ArgumentsParser; parser for command line arguments
- listentry.cpp		- added support for tooltips
- tooltip.cpp		- added support for multi line text

- removed ObjectManager
- removed ObjectProperties
- upgrade to libXML2 version 2.6.16

18.11.04 00:06 - smooth alpha 0.8.65.0

- editbox.cpp		- improved multiline editbox
- renderer.cpp		- started implementation of an XUL renderer
- window.cpp		- windows can now be shown minimized initially
- array.cpp		- improved smooth::Array implementation
- file.cpp		- new class: File; basic file handling routines
- directory.cpp		- new class: Directory; basic directory handling routines
- signal.cpp		- improved signals and slots implementation
- extended.cpp		- improved Extended<> class
			- implemented -> and * operators
- math.cpp		- implemented integer versions of Abs, Pow, Min, Max and Mod
- form.cpp		- class Primitive renamed to Form
- container.cpp		- moved into namespace GUI
			- containers now inherit from Widget

- added auto registration for backends (just compile and link any new backends to use them; no need to change existing code)
- added the fribidi library to support RTL scripts on all systems
- improved smooth Translator utility
- removed large fonts support; it will be reimplemented later
- added an SDL threads backend
- added XLib backends for Bitmaps and Surfaces
- added an IOLib driver for accessing files with Unicode filenames

11.03.04 15:42 - smooth alpha 0.8.64.0

- rect.cpp		- new methods: Bool DoRectsOverlap(Rect, Rect); and Rect OverlapRect(Rect, Rect);
- widget.cpp		- new method: Bool IsAffected(Rect &); replaces corresponding STK function
- window.cpp		- splitted into Frontend and Backend parts
			- fixed crashes on Windows 9x
- windowgdi.cpp		- new class: WindowGDI; implements Window API for Win32 systems
- bitmap.cpp		- splitted into a frontend and a system dependent backend part
- surface.cpp		- splitted into a frontend and a system dependent backend part
			- made thread safe
- messagebox.cpp	- S::SMOOTH::MessageBox is now S::QuickMessage
			- renamed MessageBoxApp to MessageDlg
			- MessageDlg can now show a CheckBox with a message
- callbackn.cpp		- You can now connect values directly to the Callback, the connected value will be returned without any function being called
- config.cpp		- new class: Configuration; an interface to XML configuration files
- tipodaydlg.cpp	- new dialog: 'Tip of the Day' dialog window
- menuentry.cpp		- started redesign of the menu system - MenuEntry is now a Widget
- mutex.cpp		- splitted into frontend and backend parts
- semaphore.cpp		- splitted into frontend and backend parts
- thread.cpp		- splitted into frontend and backend parts
			- revised and improved Thread API
- timer.cpp		- splitted into frontend and backend parts
			- wrote SDL backend for Timers
- string.cpp		- removed IsUTF8() method as this is handled automatically by ConvertString(...)
			- new method IsUnicode()
- array.cpp		- fixed a stack overflow (recursion) in RemoveAll() if an Array has too many entries
- editbox.cpp		- added signal: onEnter; emitted when the user finishes input with enter/return
- event.cpp		- new class: implements system events
- loop.cpp		- generalized event handling

- new namespace GUI::Dialogs contains all dialogs plus MessageBox (now MessageDlg) and SplashScreen
- new namespace Threads contains everything related to multi threading
- new namespace System contains classes System and Timer
- removed ThreadManager
- removed some Windows API calls
- removed smooth Toolkit (STK, stk.cpp)
- removed mpToolkit (toolkit.cpp)
- removed threads support from LiSA
- switched to an XML ToDo list system
- add DTDs for ConfigFile and LangFile XML file types
- many smaller bugfixes and improvements
- fixed Makefile.static

28.12.03 23:45 - smooth alpha 0.8.63.0

- string.cpp		- new method: Replace(const String &, const String &); search for the first string and replace with the second
			- new method: ComputeCRC32(); get the CRC32 hash sum of the string
- i18n.cpp		- new class: Translator; implements the i18n system known from BonkEnc
- extended.cpp		- new template: provides support for data driven code execution (Extended Data Types, EDT)
- image.cpp		- renamed class Bitmap to Image
- bitmap.cpp		- new class: Bitmap; abstraction of bitmap objects in memory
- bitmapgdi.cpp		- new class: BitmapGDI; Bitmap implementation for Windows GDI surfaces

- modified many APIs to use GUI::Bitmap instead of HBITMAP
- removed obsolete friend declarations
- changed classes directory layout
- added support for right-to-left scripts like Arabic or Hebrew
- improved stability on Windows 9x/ME
- upgraded to libxml v2.5.10
- removed libpicture
- separated iconv from smooth - it is now only required for using non-latin scripts
- smaller improvements
- some bufixes
- license changed to 'The Artistic License, Version 2.0'

03.07.03 17:13 - smooth alpha 0.8.62.0

- string.cpp		- renamed IntToString to FromInt, DoubleToString to FromFloat
			- renamed ToDouble to ToFloat
			- new method: SetOutputFormat(const char *);
			- string only uses unicode internally now
			- default input format is now ISO-8859-1 again
			- String no longer hangs when input doesn't match input format
			- buffers returned from ConvertTo or SetInputFormat are now deleted regularly
- window.cpp		- Paint() now uses SP_UPDATE
			- added new callback: Menu *getTrackMenu(Int mouseX, Int mouseY)
			- fixed issues with modal and topmost windows
			- removed SM_MOUSELEAVE message (functionality is now integrated in Window::IsMouseOn(...))
			- new signal: onResize(Void)
- surface.cpp		- modified StartPaint and EndPaint methods
			- added PaintRect method: updates the requested region
- pciio.cpp		- read-only files can now be opened
- button.cpp		- new method: SetBackgroundColor(Int)
			- a double-click is now handled as two single clicks
- widget.cpp		- new method: SetFlags(Int), allows to set generic flags for widgets
			- onClick now takes two parameters, the x and y position of the mouse pointer
- listbox.cpp		- support for hiding the scrollbar and header
			- added methods to remote control scrolling
			- added an LF_MULTICHECKBOX flag; support for selecting multiple entries
- array.cpp		- improved speed of GetNthEntry()
			- renamed DeleteEntry to RemoveEntry, DeleteAll to RemoveAll
			- fixed a bug that crashed Array<t> when an entry was inserted in a previously cleaned array
- list.cpp		- class List now inherits from class Array<ListEntry *>
			- new method: SetReferenceList(List *), lets the list stay synchronized with the reference
			- renamed Cleanup() to RemoveAll()
- signaln.cpp		- slots can now be disconnected from signals
			- slots taking zero parameters can now be connected to any signal
			- SetParentObject can be used to specify an object that will automatically be protected on Signal::Emit
- titlebar.cpp		- hide min/max buttons if both are inactive
- editbox.cpp		- added support for dropdown lists with default strings
- font.cpp		- new class: abstraction of font metrics
- fontdlg.cpp		- implemented a font selection dialog
- background.cpp	- messages are now sent to all threads; fixes some problems with multithreaded applications
- document.cpp		- added support for parsing XML documents in memory
- popupview.cpp		- popups now open automatically when the mouse is moved on a popup entry
- menubar.cpp		- iconbars now support bigger icons
- shortcut.cpp		- new class: provides support for keyboard shortcuts

- fixed programs slow down when running for a longer time
- UnregisterObject() is no longer required unless you are removing an Object before the program quits
- introduced a new font management system
- fixed some PopupMenu issues
- upgraded to IOLib v4.9.14.0
- added support for Windows 95
- many bugfixes

16.03.03 07:00 - smooth alpha 0.8.61.0

- math.cpp		- new class: contains static mathematical functions
- binary.cpp		- new class: contains static binary helper functions
			- replaces old binary helper functions
- datetime.cpp		- new class: merges old SMOOTHDate and SMOOTHTime classes
- divider.cpp		- renamed old SMOOTHDivisionbar class
- tabwidget.cpp		- renamed old SMOOTHTabRegister class
- pciio.cpp		- integrated LibPCI into the main library (will be replaced by a new API later)
- window.cpp		- Windows now create a Layer automatically, so you can register Layer objects at a Window object
			- new method: Close()
			- new method: IsMouseOn(Rect)
			- new methods: MouseX(), MouseY()
			- new methods: Maximize(), Restore()
			- new method: SetMaximumSize(Size)
- stk.cpp		- removed function CloseWindow(Window *)
			- removed class Setup
- colordlg.cpp		- color box now updates when the vertical hue selector is moved
- system.cpp		- new class: includes basic functionality like GUIDs
- array.cpp		- implemented static GetNthEntry method
- widget.cpp		- new class: base class for GUI objects
- setup.cpp		- new class: replaces old SMOOTH::Setup
- object.cpp		- moved many methods to class GUI::Widget
- timer.cpp		- Timers no longer need to be registered and are now independent of Windows
- surface.cpp		- new method: Gradient(...), replaces same function in toolkit.cpp
- input.cpp		- new class: contains mouse and keyboard input functionality
- droparea.cpp		- new class: receiver for drag & drop files
- button.cpp		- new methods: SetFlags(Int), GetFlags(), flags: BF_NORMAL, BF_NOFRAME
- editbox.cpp		- support for 'Home' and 'End' keys
			- support for marking text
			- support for copy and paste to/from clipboard
			- fixed other editbox issues

- new namespace: smooth alias S
- new namespace: smooth::XML
- new namespace: smooth::GUI
- ported the whole library to the new smooth namespace layout
- added the pcitools (ras2pci and pci2ras)
- TestKey now displays Unicode character codes
- replaced the 'Procs' by a new template based callback mechanism
- added support for signals and slots
- Threads, Semaphores and Mutexecs no longer need to be registered
- upgraded libxml to version 2.5.1
- fixed the flickering when resizing a window

16.11.02 18:51 - smooth alpha 0.8.60.0

- listbox.cpp		- now uses the SMOOTHSurface interface
			- implemented Show() and Hide() functions
			- improved entry adding
			- improved speed
			- new function: AllowReselect(SMOOTHBool)
- scrollbar.cpp		- added mouse wheel support
			- added support for the VK_PRIOR and VK_NEXT keycodes for mouse wheel replacement on some notebooks
- editbox.cpp		- improved IME support
- string.cpp		- new function: ConvertTo(char *encoding)
			- new function: CompareN(const SMOOTHString &, int);
- document.cpp		- fixes in SaveFile
			- new function: SetEncoding(SMOOTHString)

- upgraded to bzip2 v1.0.2
- upgraded to IOLib v4.9.13.0
- upgraded to iconv v1.8
- new translator application to create and edit xml language files

20.09.02 23:21 - smooth alpha 0.8.59.0

- groupbox.cpp		- fixed Hide() function
- parser.cpp		- removed class SMOOTHXMLParser (XML parser is still present, but integrated into SMOOTHXMLDocument)

- upgraded to IOLib v4.9.8.0
- fixed some minor bugs

18.08.02 12:15 - smooth alpha 0.8.58.1

- objectmanager.cpp	- fixed a bug that could lead to an infinite loop when leaving a smooth application
- popupview.cpp		- fixed a bug that could lead to crashes
- editbox.cpp		- now uses WM_CHAR messages to get character codes

- implemented a new standard dialogs api
- smooth uses windows dialogs now

28.06.02 16:06 - smooth alpha 0.8.58.0

- titlebar.cpp		- fixed some minor bugs (maximizing)
- editbox.cpp		- EditBoxes with EDB_NUMERIC style accept decimal numbers now
- drag.cpp		- new class: SMOOTHDragControl; allows easy moving of windows
- layer.cpp		- added support for colored layers
			- allowed SetMetrics for layers
- date.cpp		- new class: SMOOTHDate
- time.cpp		- new class: SMOOTHTime
- object.cpp		- removed containerindex variable and replaced it with myContainer
			- added GetRealPosition from stk.cpp
			- a bit of 'code beautifying'
			- new functions EnterProtectedRegion and LeaveProtectedRegion
- popupmenu.cpp		- splitted to PopupMenu and PopupView
			- complete reimplementation
			- many bugfixes (fixes bug #0018)
- popupview.cpp		- new class: viewing of popup menus
- string.cpp		- ImportMBCS uses libiconv now
			- replaced SIF_ANSI with SIF_ISO (ISO-8859-1)
- hyperlink.cpp		- great increase in API compatibility
- menu.cpp		- replaced SMOOTHMenuEntry with Entry
			- restructured Entry
			- entries can now have a description that is displayed in the statusbar
- tree.cpp		- replaced SMOOTHTreeEntry with Entry
- list.cpp		- replaced SMOOTHListEntry with Entry
- document.cpp		- new class: SMOOTHXMLDocument
- node.cpp		- new class: SMOOTHXMLNode
- attribute.cpp		- new class: SMOOTHXMLAttribute
- window.cpp		- new function: SetStatusText - changes the text of the statusbar (if it exists)
			- new function: SetMinimumSize
- background.cpp	- implemented a method for save deletion of objects
- stk.cpp		- new function: DeleteObject(SMOOTHObject *)
- surface.cpp		- metaclass for surfaces (currently only Windows GDI)
- surfacegdi.cpp	- surface implementation for Windows GDI
- thread.cpp		- Pause() and Continue() are no longer supported

- removed session management and ODS functionality (will be readded later)
- SMOOTH now uses LiSAThreads on all systems
- removed SMOOTHDrawable class
- renamed SMOOTHRegister to SMOOTHTabRegister
- allowed compilation without Unicode support
- added a test for the 'Microsoft Sans Serif' font
- many bugfixes, unifications and 'code beautifying'
- added basic smooth types (SMOOTH* {Bool, Byte, Float, Int, Short, Void})
- replaced RECT, POINT and SIZE variables by SMOOTHRect, SMOOTHPoint and SMOOTHSize
- updated Copyright information
- updated Progressive Setup
- fixed errors in RecArray
- updated IOLib to version 4.9.6.0
- updated libxml2 to version 2.4.13
- integrated libiconv v1.7
- integrated LiSA
- many restructurings
- started the QNX port
- finished the MSVC port
- smooth is now spelled with lower case letters
- replaced the roadmap with a more extensive ToDo list
- changed to english as the only language in ChangeLog, ToDo, Buglist, etc

23.12.01 17:07 - smooth alpha 0.8.57.0

- window.cpp		- Container Vereinheitlichung abgeschlossen
- menubar.cpp		- vertikale Menubars implementiert
			- Fehler behoben
- primitive.cpp		- Basisklasse für geometrische Primitive
- point.cpp		- Abstraktion von Punkten
- size.cpp		- Abstraktion von Breite und Höhe
- rect.cpp		- Abstraktion von Rechtecken
- line.cpp		- Abstraktion von Linien
- dllmain.cpp		- SMOOTHDllMain durch DllMain ersetzt (behebt Fehler)
- object.cpp		- Paint() Methode durch Paint(int) ersetzt - Vorbereitung für Themes
- containertype.cpp	- neue Klasse: Verwaltung verschiedener Container-Typen - ersetzt SMOOTHObjectInfo
- hyperlink.cpp		- Links verändern jetzt die Farbe, wenn mit der Maus darauf gezeigt wird

- SMOOTHObjectInfo Klasse entfernt
- SMOOTH* Klassen können jetzt als S* geschrieben werden
- LibXML Bibliothek integriert
- 'Gray' wird jetzt überall mit a geschrieben
- IOLib auf Version 4.0b aktualisiert
- RecArray durch SMOOTHArray ersetzt (und Update auf Version 0.10.4.0 (MSVC kompatibel))
- long long's entfernt (für MSVC Kompatibilität)
- alle Object ID's werden jetzt mit SMOOTH::RequestObjectID() ermittelt
- Anpassungen an vielen Objekten

24.07.01 18:15 - smooth alpha 0.8.56.0

- designer.cpp		- neue Anwendung: Dialogeditor
- window.cpp		- SM_MOUSEMOVE Nachrichten, die von der SMOOTHBackgroundApplication kommen, werden jetzt nicht mehr an die MessageProc weitergegeben
			- wertet jetzt auch WM_NC* Nachrichten aus
			- updaterect wird jetzt korrekt gesetzt
- popupmenu.cpp		- Popups werden jetzt korrekt geschlossen
- titlebar.cpp		- die Größe von maximierten Fenstern kann jetzt nicht mehr geändert werden
- drawable.cpp		- Blitting Funktionen übernehmen jetzt Source und Destination Rect
- activearea.cpp	- SetColor ruft jetzt die eigene Paint Funktion auf (statt wnd->Paint())
- toolwnd.cpp		- updaterect wird jetzt korrekt gesetzt
- client.cpp		- zeichnet jetzt nur noch den Bereich im Updaterect neu
- mdiclient.cpp		- zeichnet jetzt nur noch den Bereich im Updaterect neu
- server.cpp		- Anpassungen
- sessionmanagement.cpp	- Fehler #0014 behoben
- hyperlink.cpp		- objprops->size enthält jetzt die korrekte Größe
- i18n.cpp		- Falsche Zuordnung der chinesischen Zeichensätze behoben
			- Standardschrift ist jetzt "MicroSoft Sans Serif" statt "MS Sans Serif" (Unicode Schriftart)
			- Standardschrift für Japanisch: "MS PGothic"
			- Sprachunterstützung verbessert
- string.cpp		- Unabhängigkeit von mpstring
			- Unterstützung von Unicode
- stk.cpp		- Layer-Objekte, die außerhalb des Layers liegen, werden jetzt korrekt neugezeichnet
- button.cpp		- Unterstützung für Tooltips implementiert
- tooltip.cpp		- Neue Funktion: SetTimeout(...)

- Komplett auf Unicode umgestellt
- Übersetzungen angepasst
- mpstring Library entfernt
- Progressive Setup aktualisiert
- IOLib auf Version 4.0a aktualisiert
- RecArray erweitert (behebt Fehler #0013)
- Anpassungen an fast allen Klassen

21.06.01 15:58 - smooth alpha 0.8.55.0

- tooltip.cpp		- neue Klasse: SMOOTHTooltip
- stk.cpp		- neue Variablen: TooltipColor, TooltipTextColor

07.06.01 19:49 - smooth alpha 0.8.54.0

- string.cpp		- neue Klasse: SMOOTHString
- objecttype.cpp	- neue Klasse: Abstrahiert Objekttypen
- combobox.cpp		- meldet sich jetzt als 'Owner' des ToolWindows an
- toolwindow.cpp	- gibt sich jetzt als OBJ_WINDOW kompatibel aus (über IsTypeCompatible; behebt Fehler #0017)

- Dokumentation erweitert
- Anpassungen an fast allen Objekten
- IOLib Klassen werden von smooth jetzt als SMOOTHStream, SMOOTHInStream und SMOOTHOutStream exportiert
- Progressive Setup upgedatet
- IOLib und IOLib-Filters auf Version 4.0 aktualisiert

30.05.01 18:26 - smooth alpha 0.8.53.0

- window.cpp		- benutzt jetzt automatisch die erste Menubar
- filedlg.cpp		- Verbesserungen
- dirdlg.cpp		- Verbesserungen
- menubar.cpp		- Menüs werden jetzt korrekt geschlossen
- drawable.cpp		- neue Klasse: SMOOTHDrawable
- stk.cpp		- GetApplication, GetLayer, GetWindow durch GetObject ersetzt

- benutze jetzt neue MinGW32 Entwicklungsumgebung
- Programme stürzen nicht mehr ab, wenn nicht alle Objekte deregistriert und gelöscht werden
- IOLib auf Version 4.0-pre2 aktualisiert
- Anpassungen an fast allen Objekten
- Progressive Setup upgedatet
- kit und include Verzeichnisse zusammengeführt

20.04.01 16:57 - smooth alpha 0.8.52.0

- menubar.cpp		- Vereinfachungen
			- Geometrieverbesserungen
- timer.cpp		- führt jetzt objprops->proc aus
- object.cpp		- Konstante OBJ_ICONBAR entfernt
- objectinfo.cpp	- Anpassungen

- Progressive Setup upgedatet

12.04.01 14:57 - smooth alpha 0.8.51.0

- window.cpp		- Kann jetzt mehrere Menubars aufnehmen
			- Containerschnittstelle für OR_TOP, OR_BOTTOM, OR_CENTER und OR_FREE Objekte unifiziert
- menubar.cpp		- Menubar und Iconbar zusammengeführt
			- Anpassungen
- titlebar.cpp		- Anpassungen
- client.cpp		- Anpassungen
- mdiclient.cpp		- Anpassungen

- Iconbar Objekt entfernt

06.04.01 15:34 - smooth alpha 0.8.50.0

- thread.cpp		- Startverhalten der Threads korrigiert
			- Threads werden jetzt ordnungsgemäß angehalten und gelöscht
- mutex.cpp		- Mutex Unterstützung integriert
- semaphore.cpp		- Semaphoren Unterstützung integriert
- listbox.cpp		- neue Funktion: ModifyEntry
- combobox.cpp		- neue Funktion: ModifyEntry
- sessionmanagement.cpp	- einige Funktionen gehören jetzt zur Klasse SMOOTH
- odsmanager.cpp	- einige Funktionen gehören jetzt zur Klasse SMOOTH
- definitions.cpp	- neue smooth Messages
- progressbar.cpp	- IntegerToString Aufrufe durch itos ersetzt
- colordlg.cpp		- IntegerToString Aufrufe durch itos ersetzt
- toolkit.cpp		- mpToolkit ist jetzt Bestandteil der Core Bibliothek
- messagebox.cpp	- Messageboxen ohne Titel sind jetzt möglich
- winapp.cpp		- SMOOTH::Init erzeugt jetzt den mainObjectManager usw.
- serverdlg.cpp		- Fehler #0015 behoben
			- Fehler #0016 behoben
- timer.cpp		- neue Klasse: SMOOTHTimer
- popupmenu.cpp		- fast komplettes Rewrite

- Anpassungen an vielen Objekten
- IOLib aktualisiert

18.03.01 15:47 - smooth alpha 0.8.49.0

- thread.cpp		- nach Linux portiert (ohne Pause und Continue Methoden)
			- kann jetzt auch Funktionen außerhalb von Funktionen verwalten
- metrics.cpp		- Konstanten werden jetzt nicht mehr exportiert
- popupmenu.cpp		- benutzt jetzt Toolkit-Funktionen zum Blitten
- divisionbar.cpp	- SMOOTHDivisionbar und SMOOTHLayerDivisionbar zusammengeführt
			- benutzt jetzt mainObjectManager um andere Divisionbars zu finden
- stk.cpp		- neue Klasse: SMOOTH
- winapp.cpp		- Farbvariablen befinden sich jetzt in der Klasse SMOOTH
- window.cpp		- kann jetzt mehrere Layer aufnehmen
- titlebar.cpp		- wird jetzt nicht mehr inaktiv, wenn eine ComboBox geöffnet wird
- filedlg.cpp		- Layout verändert
- messagebox.cpp	- Führt unter Windows jetzt ein MessageBeep aus

- Anpassungen in fast allen Dateien
- Copyright Informationen aktualisiert
- mpToolkit erweitert
- Progressive Setup aktualisiert

18.02.01 17:32 - smooth alpha 0.8.48.1

- optionbox.cpp		- wird jetzt sichtbar deaktiviert

- Lizenz angepasst
- BeatClock Version 2.0 fertiggestellt

18.02.01 15:56 - smooth alpha 0.8.48.0

- window.cpp		- Verbesserungen an RegisterObject und UnregisterObject
- popupmenu.cpp		- Fehler behoben, der dazu führte, dass nur ein Popup Menü gleichzeitig geöffnet werden konnte
- divisionbar.cpp	- SMOOTHDivisionbar benutzt jetzt nicht mehr SMOOTHWindow::divisionbars
			- SMOOTHLayerDivisionbar benutzt jetzt nicht mehr SMOOTHLayer::assocObjects
- client.cpp		- benutzt jetzt nicht mehr SMOOTHWindow::divisionbars
- mdiclient.cpp		- benutzt jetzt nicht mehr SMOOTHWindow::divisionbars
- layer.cpp		- SMOOTHLayerDivisionbar ist kein friend mehr

- Verbesserungen der BeatClock
- LibPCI unterstützt jetzt BZIP2 Komprimierung

13.02.01 17:56 - smooth alpha 0.8.47.0

- arrows.cpp		- SetTimer wird jetzt nicht mehr bei jedem Klick aufgerufen
- scrollbar.cpp		- SetTimer wird jetzt nicht mehr bei jedem Klick aufgerufen
- definitions.cpp	- neue Konstante: SMOOTHBreak
- editbox.cpp		- neuer Stil: EDB_ASTERISK

- Anpassungen an vielen Objekten
- mpString Bibliothek aktualisiert

12.02.01 18:13 - smooth alpha 0.8.46.1

- Die Farbe RGB(192, 192, 192) wird jetzt automatisch zur Hintergrundfarbe

12.02.01 17:10 - smooth alpha 0.8.46.0

- editbox.cpp		- Erweiterungen

- Fehler am Server behoben
- Anpassungen an vielen Objekten
- Progressive Setup aktualisiert
- RecArray auf Version 0.10.2.0 upgedatet

08.02.01 20:21 - smooth alpha 0.8.45.0

- layer.cpp		- Paint() ruft sich jetzt selbst wieder auf, falls es unterbrochen wird
- definitions.cpp	- neue Message: SM_MOUSELEAVE
- window.cpp		- Anpassungen
- titlebar.cpp		- Loop benutzt jetzt standardmäßig GetMessage() statt PeekMessage()
- scrollbar.cpp		- Process() unterbricht jetzt nicht mehr die Message Bearbeitung bei WM_MOUSEMOVE

- Anpassungen an vielen Objekten
- IOLib upgedatet

07.02.01 20:53 - smooth alpha 0.8.44.0

- background.cpp	- Fehler behoben
- titlebar.cpp		- Sendet jetzt SM_LOOSEFOCUS Message, wenn Fenster verschoben werden soll
- hyperlink.cpp		- Verbesserungen
- editbox.cpp		- Erweiterungen
- window.cpp		- Fehler bei der Cursorbehandlung behoben

- RecArray auf Version 0.10.1.0 aktualisiert

06.02.01 20:14 - smooth alpha 0.8.43.0

- background.cpp	- neue Klasse: Sendet im Hintergrund WM_MOUSEMOVE Messages in regelmäßigen Abständen an alle Fenster
- dllmain.cpp		- Instantiiert jetzt SMOOTHBackgroundApplication
- winapp.cpp		- Anpassungen
- window.cpp		- Definition von NULLWND entfernt

04.02.01 19:04 - smooth alpha 0.8.42.0

- editbox.cpp		- Verbesserungen
- winapp.cpp		- SMOOTHLoop() aufgeräumt
- thread.cpp		- Threads werden jetzt erst gestartet, wenn ein Loop aktiv ist

01.02.01 20:35 - smooth alpha 0.8.41.1

- stk.cpp		- Anpassungen

- Verbesserungen an LibPCI
- komplett auf PCIFF umgestellt

01.02.01 15:31 - smooth alpha 0.8.41.0

- stk.cpp		- benutzt jetzt IOLib statt Windows Funktionen

- LibPCI integriert

31.01.01 20:16 - smooth alpha 0.8.40.0

- IOLib auf Version 4.0-pre1 aktualisiert
- Progressive Setup aktualisiert

11.01.01 19:18 - smooth alpha 0.8.39.0

- layer.cpp		- Fehler in Hide() behoben
- stk.cpp		- neue Funktion: RequestGUID() ermittelt einen eindeutiges Handle
- editbox.cpp		- kleinere Verbesserungen

- Anpassungen am Server - Befehl getGUID implementiert
- Objekte an neues GUID System angepasst

06.01.01 19:54 - smooth alpha 0.8.38.0

- combobox.cpp		- Fehler behoben
- container.cpp		- prüft jetzt, ob Objekte NULL sind
- application.cpp	- prüft jetzt, ob Objekte NULL sind
- layer.cpp		- prüft jetzt, ob Objekte NULL sind
- window.cpp		- prüft jetzt, ob Objekte NULL sind
- register.cpp		- prüft jetzt, ob Objekte NULL sind
- object.cpp		- zwei neue Funktionen: SetToolTip() und GetToolTip() (bisher aber nicht von Objekten implementiert)

04.01.01 20:03 - smooth alpha 0.8.37.0

- editbox.cpp		- Fehler in SetText() behoben
- combobox.cpp		- Fehler behoben

- Verbesserungen am Server

03.01.01 21:55 - smooth alpha 0.8.36.1

- combobox.cpp		- Font kann jetzt verändert werden
			- geometrische Verbesserungen
- listbox.cpp		- Font kann jetzt verändert werden
			- Fehler behoben

03.01.01 18:22 - smooth alpha 0.8.36.0

- list.cpp		- SelectEntry() in SelectListEntry() umbenannt
			- Cleanup() in CleanupList() umbenannt
- combobox.cpp		- neue Funktionen: SelectEntry() und Cleanup()
			- AddEntry() und RemoveEntry() rufen jetzt Paint() auf
- listbox.cpp		- neue Funktionen: SelectEntry() und Cleanup()
			- AddEntry() und RemoveEntry() rufen jetzt Paint() auf

- Progressive Setup upgedatet
- Versionsinfo aktualisiert

27.12.00 21:56 - smooth alpha 0.8.35.1

- Fehler in mpToolkit behoben
- Progressive Setup upgedatet

27.12.00 18:49 - smooth alpha 0.8.35.0

- Versionsinformationen upgedatet
- IOLib auf Version 3.9.9.0 aktualisiert

29.11.00 18:22 - smooth alpha 0.8.34.0

- combobox.cpp		- Grafikfehler behoben
- editbox.cpp		- Geschwindigkeitsverbesserungen
			- Fehler behoben
- objectproperties.cpp	- checked und clicked sind jetzt Eigenschaften von SMOOTHObjectProperties
- button.cpp		- Anpassungen
- object.cpp		- Erweiterungen in SetText();

28.11.00 22:38 - smooth alpha 0.8.33.2

- window.cpp		- neuer Fensterstil: SS_TOOLWINDOW
- toolwindow.cpp	- ToolWindows sind jetzt SS_TOOLWINDOW

28.11.00 20:43 - smooth alpha 0.8.33.1

- toolwindow.cpp	- ToolWindows sind jetzt SS_APPTOPMOST

28.11.00 20:30 - smooth alpha 0.8.33.0

- toolwindow.cpp	- neue Datei: intern verwendete Fenster für abreissbare Menüs etc
- window.cpp		- Anpassungen
			- Messages werden jetzt an ToolWindows weitergeleitet
- stk.cpp		- Fehler behoben, der dazu führte, dass MDIWindows und ToolWindows nicht als Fenster angesehen wurden
- objectinfo.cpp	- Anpassungen
- combobox.cpp		- benutzt jetzt ToolWindow um ListBox anzuzeigen
- toolkit.cpp		- neue Funktionen: GetContext, FreeContext

- alle Vorkommen von GetWindowDC durch GetContext ersetzt
- IOLib auf Version 3.3 upgedatet

21.11.00 20:19 - smooth alpha 0.8.32.0

- toolkit.cpp		- neue Funktionen: GetContext(), FreeContext()

- Anpassungen an einigen Objekten

20.11.00 21:11 - smooth alpha 0.8.31.0

- toolkit.cpp		- weitere Funktionen nach Linux portiert
			- CreateBitmapInfo Funktion entfernt
- hyperlink.cpp		- Bitmap-Link wertet jetzt SIZE Parameter aus
- bitmap.cpp		- Konstruktor übernimmt jetzt auch SIZE Parameter

- einige (int)'s durch rounds() ersetzt

19.11.00 21:11 - smooth alpha 0.8.30.0

- scrollbar.cpp		- Fehler behoben, der dazu führte, dass Elemente hinter einer ComboBox den Focus bekommen konnten
- object.cpp		- Fehler in Process() behoben
- editbox.cpp		- Start des Rewrites des EditBox Objekts
- toolkit.cpp		- Fehler in GetTextSizeX() behoben
- colordlg.cpp		- Dialog an kleine Schriften angepasst
			- Fehler in PaintProc behoben

18.11.00 18:12 - smooth alpha 0.8.29.0

- viele Anpassungen für Linux
- alle Klassen im Verzeichnis classes/basic funktionieren jetzt unter Linux

17.11.00 18:07 - smooth alpha 0.8.28.0

- server.cpp		- Port wird jetzt richtig gespeichert
- definitions.cpp	- typedefs für RECT, POINT und SIZE auf nicht-Windows Systemen hinzugefügt

- Vorbereitungen für den Linux Port
- windows.h wird jetzt von definitions.h eingebunden
- Libraries lassen sich jetzt unter Linux kompilieren. FSTools, libPicture und mpToolkit sind dort allerdings nicht vollständig

16.11.00 18:00 - smooth alpha 0.8.27.0

- serverdlg.cpp		- Passwortdialog an neues Layeroffset angepasst
- window.cpp		- Fehler behoben, der dazu führte, dass ein Programm auch nach Bestätigung nicht mit einer älteren smooth Version gestartet werden konnte

15.11.00 21:06 - smooth alpha 0.8.26.0

- andere Libraries in den Source Tree integriert
- smooth wird jetzt unter der "Artistic License" veröffentlicht
- Copyright Informationen zu allen Code Dateien hinzugefügt

12.11.00 19:14 - smooth alpha 0.8.25.1

- combobox.cpp		- ListBox-Offset korrigiert
- register.cpp		- Fehler behoben

- Tracing wird jetzt nicht mehr mitkompiliert

12.11.00 17:32 - smooth alpha 0.8.25.0

- window.cpp		- Fehler beim Deregistrieren von Layern behoben
- register.cpp		- Layeroffset und -größe korrigiert
- metrics.cpp		- Defaulthöhe von ListBoxen angepasst
- scrollbar.cpp		- 'oldstyle'-Konstruktor entfernt
- listbox.cpp		- 'oldstyle'-Konstruktor entfernt
			- ScrollbarProc ist jetzt Member-Funktion
- combobox.cpp		- ListBoxProc ist jetzt Member-Funktion

09.11.00 16:55 - smooth alpha 0.8.24.0

- combobox.cpp		- Darstellungsfehler behoben
- colordlg.cpp		- kleine Geschwindigkeitsverbesserungen

08.11.00 21:09 - smooth alpha 0.8.23.1

- i18n.cpp		- neue Funktion SMOOTHGetDefaultLanguage()

- Standardsprache wird jetzt automatisch ausgewählt

08.11.00 18:24 - smooth alpha 0.8.23.0

- window.cpp		- Layeroffset und -größe korrigiert
- text.cpp		- Texthöhenfehler behoben
- button.cpp		- Texthöhenfehler behoben
- listbox.cpp		- Anpassungen
- messagebox.cpp	- Anpassungen
- combobox.cpp		- Anpassungen
- colordlg.cpp		- Geschwindigkeitsverbesserungen

- Compilerwarnungen aktiviert
- viele Cleanups
- Anpassungen an den Dialogen

07.11.00 20:17 - smooth alpha 0.8.22.0

- editbox.cpp		- SetText() benutzt jetzt GetLine
			- Activate() entfernt
			- Deactivate() entfernt
			- Anpassungen an Process()
			- Timer angepasst
- scrollbar.cpp		- Timer angepasst
- arrows.cpp		- Timer angepasst
- splashscreen.cpp	- Timer angepasst
- divisionbar.cpp	- Hide() funktioniert jetzt
- client.cpp		- Anpassungen
- listbox.cpp		- zeichnet jetzt Scrollbar neu

06.11.00 20:58 - smooth alpha 0.8.21.1

- object.cpp		- Fehler in Hide() behoben

- Toolkit upgedatet
- Alle Sleep() Aufrufe durch Wait() ersetzt
- Tracing abgeschaltet

06.11.00 19:43 - smooth alpha 0.8.21.0

- editbox.cpp		- Paint() benutzt jetzt GetLine()
- object.cpp		- Hide() zeichnet jetzt nicht mehr auf den Desktop

- Toolkit upgedatet
- Fehler im Server behoben

30.10.00 20:30 - smooth alpha 0.8.20.0

- threadmanager.cpp	- neue Datei: verwaltet Threads
- stk.cpp		- GetNewObjectID(...) heisst jetzt RequestObjectID(...)
			- neue Funktion: RequestObjectHandle(...) gibt ein gültiges Objekt Handle zurück
- dllmain.cpp		- Anpassungen
- object.cpp		- Anpassungen
- i18n.cpp		- neue Variable: TXT_ERROR_THREADMANAGEREXISTS
- thread.cpp		- Registriert sich jetzt beim ThreadManager
- winapp.cpp		- Anpassungen

29.10.00 21:43 - smooth alpha 0.8.19.0

- register.cpp		- überflüssigen Code entfernt

- IOLib auf Version 3.2 aktualisiert
- fsTools aktualisiert
- mpTrace aktualisiert
- exception handling abgeschaltet

16.10.00 15:45 - smooth alpha 0.8.18.0

- object.cpp		- neue Funktion: SetPosition(...);
			- neue Funktion: SetMetrics(...);
			- neue Funktion: GetTextSize(...);
			- Funktion SetText(...) verbessert
			- Funktionen Activate(...) und Deactivate(...) verbessert
			- Fehler behoben
- button.cpp		- Funktion SetText(...) entfernt
			- Funktion GetSize(...) entfernt
			- Anpassungen an neue API
- checkbox.cpp		- Funktion SetText(...) entfernt
- objectproperties.cpp	- neue Variable: SIZE tsize
- metrics.cpp		- Variable METRIC_BUTTONTXTHEIGHT entfernt
- text.cpp		- Funktion SetText(...) entfernt
			- Funktion GetSize(...) entfernt
			- Anpassungen
			- Multiline Fähigkeiten verbessert
- slider.cpp		- Funktion SetValue(...) vereinfacht
			- Verbesserungen
- register.cpp		- Verbesserungen
- stk.cpp		- Funktion Affected(...) verbessert
- layer.cpp		- Funktion Paint(...) verbessert
- groupbox.cpp		- Funktion SetText(...) entfernt
			- Funktion GetSize(...) entfernt
			- Anpassungen

- Programm ObjTest zum Testen von smooth Objekten hinzugefügt
- Progressive Setup aktualisiert
- mpToolkit aktualisiert

08.10.00 16:58 - smooth alpha 0.8.17.0

- window.cpp		- Grafikfehler behoben

- mpToolkit aktualisiert

07.10.00 14:37 - smooth alpha 0.8.16.0

- window.cpp		- kleinere Verbesserungen
- editbox.cpp		- Fehler behoben
- i18n.cpp		- neue Variable: I18N_DEFAULTFONT
- objectproperties.cpp	- Parameter für die Schriftart hinzugefügt
- object.cpp		- neue Funktion: SetFont(...);
			- neue Funktion: SetOrientation(...);
- fontdlg.cpp		- Fehler behoben
- messagebox.cpp	- Anpassungen

- Konstruktoren übernehmen jetzt keinen OR_* Parameter mehr
- Anpassungen an fast allen Objekten
- Anpassungen an den Dialogen

06.10.00 16:59 - smooth alpha 0.8.15.0

- server.cpp		- Befehl 129 implementiert
- sessionmanagement.cpp	- Fehler in SMOOTHLoadSessionData behoben
- window.cpp		- Fehler behoben
			- Dialoge können jetzt nicht mehr über das Systemmenü maximiert werden
			- Fenster können jetzt nicht mehr beliebig klein gezogen werden
			- Create() ist jetzt protected
- winapp.cpp		- Ruft jetzt SMOOTHWindow::Create() auf
- metrics.cpp		- Neue Variablen für Default- und Minimalfenstergröße
- messagebox.cpp	- Anpassungen
- splashscreen.cpp	- Anpassungen

- Anpassungen am Server
- Progressive Setup aktualisiert
- Anpassungen an den Dialogen

05.10.00 17:34 - smooth alpha 0.8.14.0

- editbox.cpp		- Grafikfehler behoben

- Procs können jetzt auch in fremden Klassen liegen
- Anpassungen an fast allen Objekten

04.10.00 16:30 - smooth alpha 0.8.13.0

- serverdlg.cpp		- Session kann jetzt mit Passwort geschützt werden
- window.cpp		- Anpassungen
- colordlg.cpp		- Anpassungen
- sessionmanagement.cpp	- Befehl setPASS implementiert
- server.cpp		- Befehl 126 implementiert

- verbessertes Verhalten von inaktiven und unsichtbaren Objekten
- Anpassungen am Server
- Passwörter werden jetzt verschlüsselt gespeichert und übertragen (allerdings mit sehr einfacher Verschlüsselung)

03.10.00 20:35 - smooth alpha 0.8.12.0

- window.cpp		- Verbesserungen bei modalen Fenstern
- server.cpp		- Passwortschutz integriert
- serverdlg.cpp		- Passwortabfrage integriert

- Server kann jetzt mit Passwort geschützt werden

- IOLib auf Version 3.0a upgedatet

30.09.00 14:03 - smooth alpha 0.8.11.0

- serverdlg.cpp		- Fehler behoben
- stk.cpp		- neue Funktion: GetSMOOTHVersion
- server.cpp		- Fehler behoben
- winapp.cpp		- Anpassungen

- Anwendungen überprüfen jetzt die smooth Version und geben ggf. eine Warnung aus
- Anpassungen am smooth Server
- mpString auf Version 0.2.13.0 aktualisiert

29.09.00 20:31 - smooth alpha 0.8.10.1

- serverdlg.cpp		- erlaubt jetzt Auswahl der Session
- sessionmanagement.cpp	- neue Funktion: SMOOTHChooseSession (intern)
- server.cpp		- Anpassungen
			- neuer Befehl implementiert: useSESS
- object.cpp		- Activate und Deactivate rufen jetzt Paint auf
- button.cpp		- Activate und Deactivate werden jetzt unterstützt

- Anpassungen am smooth Server

29.09.00 15:18 - smooth alpha 0.8.10.0

- corbamanager.cpp	- durch odsmanager.cpp ersetzt
- server.cpp		- neuer Befehl implementiert: getDATA
			- neuer Befehl implementiert: sndDATA
			- neuer Befehl implementiert: getLIST
			- neuer Befehl implementiert: sndLIST
			- neuer Befehl implementiert: srvINIT
- sessionmanagement.cpp	- neue Funktion: SMOOTHSaveSessionData
			- neue Funktion: SMOOTHLoadSessionData

- CORBA ORB entfernt
- mpTrace aktualisiert
- Server erweitert
- Fehler im Server beseitigt

24.09.00 16:46 - smooth alpha 0.8.9.0

- client.cpp		- geometrische Fehler behoben
- serverdlg.cpp		- Layout fertiggestellt
- winapp.cpp		- Anpassungen
- dialogproperties.cpp	- neue Variablen für Server Dialog

- Sprachunterstützung verbessert
- Progressive Setup aktualisiert
- Tutorial hinzugefügt
- IOLib auf Version 3.0 aktualisiert
- mpString auf Version 0.2.12.0 aktualisiert
- fsTools aktualisiert
- Server erweitert

21.09.00 20:50 - smooth alpha 0.8.8.0

- corbamanager.cpp	- neue Datei: Funktionen zur Steuerung des CORBA Interfaces
- serverdlg.cpp		- neue Datei: Dialog zur Serverauswahl
- server.cpp		- neue Datei: Funktionen zur Steuerung des smooth Servers
			- neuer Befehl implementiert: getHOST
			- neuer Befehl implementiert: getINFO
- thread.cpp		- Fehler #0012 behoben
- winapp.cpp		- Anpassungen

- mpString auf Version 0.2.11.0 upgedatet
- fsTools upgedatet
- mpTrace upgedatet
- IOLib auf Version 3.0-pre4 aktualisiert

13.09.00 18:42 - smooth alpha 0.8.7.0

- verbesserte Sprachunterstützung
- CORBA Bibliothek integriert

08.09.00 16:24 - smooth alpha 0.8.6.0

- hyperlink.cpp		- unterstützt jetzt auch Bitmaps

06.09.00 18:05 - smooth alpha 0.8.5.0

- thread.cpp		- Thread Objekt ist jetzt ein SMOOTHObject
			- ThreadProc übernimmt jetzt einen SMOOTHThread
- application.cpp	- Anpassungen

- mpString auf Version 0.2.10.0 aktualisiert
- FSTools aktualisiert

05.09.00 20:17 - smooth alpha 0.8.4.2

- thread.cpp		- neue Klasse: SMOOTHThread - Kapselung für Windows Threads
- application.cpp	- neue Funktionen: RegisterThread un UnregisterThread
- definitions.cpp	- neues Makro: SMOOTHExitThread();

05.09.00 17:57 - smooth alpha 0.8.4.1

- mpString auf Version 0.2.9.2 aktualisiert
- fsTools aktualisiert

05.09.00 16:36 - smooth alpha 0.8.4.0

- IOLib auf Version 3.0-pre3 aktualisiert
- mpString auf Version 0.2.9.0 aktualisiert
- mpTrace aktualisiert
- fsTools auf Version 0.1.4.0 aktualisiert

- Anpassungen

31.08.00 20:39 - smooth alpha 0.8.3.0

- titlebar.cpp		- Fehler in SetText() behoben
- optionbox.cpp		- Verbesserungen

- bessere Sprachunterstützung

23.08.00 20:29 - smooth alpha 0.8.2.2

- mdiwindow.cpp		- Anpassungen
- object.cpp		- Verbesserungen in Show();
- stk.cpp		- neue Funktion: GetRealPosition();
- button.cpp		- Verbesserungen
- text.cpp		- Verbesserungen

- Progressive Setup upgedatet
- Archivformat für Setup ist jetzt bzip2

23.08.00 12:50 - smooth alpha 0.8.2.1

- sessionmanagement.cpp	- neue Funktion: EnableSessionManagement();
- stk.cpp		- Funktion GetSMOOTHWindow(HWND) wird jetzt nicht mehr exportiert
			- Funktion SMOOTHCloseWindow(HWND) entfernt
- titlebar.cpp		- Anpassungen
- statusbar.cpp		- Anpassungen
- iconbar.cpp		- Anpassungen
- menubar.cpp		- Anpassungen
- definitions.cpp	- Fehler in NULLKillProc behoben
- objectinfo.cpp	- Anpassungen
- mdiwindow.cpp		- neue Klasse: Fenster, in dem MDI Daten angezeigt werden

- SessionManagement ist jetzt per default aus
- bessere Sprachunterstützung

23.08.00 10:33 - smooth alpha 0.8.2.0

- Progressive Setup upgedatet
- UPX Packer integriert

22.08.00 18:20 - smooth alpha 0.8.1.1

- window.cpp		- SMOOTHWindow(); entfernt
			- Fensterklasse hat jetzt den Namen des Fensters
- mdiclient.cpp		- neue Klasse: Clientbereich für MDI Parents

- verbesserte Sprachunterstützung
- Progressive Setup upgedatet
- neues Verzeichnis: classes/mdi - enthält Klassen für Multiple Document Interface
- neues Beispiel: MDITest

22.08.00 13:50 - smooth alpha 0.8.1.0

- treeview.cpp		- vollständige Unterstützung für große Schriften
- combobox.cpp		- vollständige Unterstützung für große Schriftarten
- editbox.cpp		- vollständige Unterstützung für große Schriftarten
- arrows.cpp		- Fehler behoben
- metrics.cpp		- Anpassungen

- Versionsnummer auf 0.8 erhöht
