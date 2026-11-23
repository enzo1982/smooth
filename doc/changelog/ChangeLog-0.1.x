ChangeLog for smooth

09.01.00 11:17 - smooth alpha 0.1.8.0

- Fehler an Headerdateien behoben
- RecArray auf Version 0.9.1.2 aktualisiert

07.01.00 20:23 - smooth alpha 0.1.7.3

- divisionbar.cpp	- Neue Klasse - SMOOTHDivisionbar
- window.cpp		- Anpassungen an SMOOTHDivisionbar
- client.cpp		- Anpassungen an SMOOTHDivisionbar

- einige Änderungen an Headerdateien
- RecArray auf Version 0.9.1.1 upgedatet

07.01.00 18:31 - smooth alpha 0.1.7.2

- RecArray auf Version 0.9.1.0 upgedatet

07.01.00 14:26 - smooth alpha 0.1.7.1

- mpTrace auf Version 0.5.1 upgedatet

07.01.00 12:45 - smooth alpha 0.1.7.0

- version.rc		- Versionsinfo kann jetzt von Windows verarbeitet werden

06.01.00 23:24 - smooth alpha 0.1.6.2

- popupmenu.cpp		- Stürzt jetzt nicht mehr ab
			- Änderung an Activate()

06.01.00 22:58 - smooth alpha 0.1.6.1

- Neue RecArray Version: 0.8.8.0
- smooth stürzt zur Zeit ab, wenn ein PopupMenu mehrere Einträge enthält

06.01.00 18:17 - smooth alpha 0.1.6.0

- popupmenu.cpp		- Neue Klasse - Verwaltet Popup Menüs
- window.cpp		- Anpassungen an neue SMOOTHPopupMenu Klasse
- menu.cpp		- Anpassungen für PopupMenu
- menubar.cpp		- Anpassungen für PopupMenu
- iconbar.cpp		- Anpassungen für PopupMenu

30.12.99 18:04 - smooth alpha 0.1.5.1

- window.cpp		- Neue Funktion SetPeekProc()
- winapp.cpp		- Peek Funktionen integriert

30.12.99 15:32 - smooth alpha 0.1.5.0

- iconbar.cpp		- SMOOTHIconbar Objekt integriert
- window.cpp		- Anpassungen für SMOOTHIconbar
- client.cpp		- Anpassungen für SMOOTHIconbar
- menu.cpp		- Änderung der SMOOTHMenu Konstanten
- stk.cpp		- Neue Funktion LoadIconbarIcon()
			- Änderungen für SMOOTHBackgroundColor

29.12.99 19:23 - smooth alpha 0.1.4.2

- RecArray auf Version 0.8.7.0 upgedatet

29.12.99 19:12 - smooth alpha 0.1.4.1

- menubar.cpp		- SMOOTHMenubar Objekt integriert
- client.cpp		- Anpassungen für SMOOTHMenubar
- window.cpp		- Anpassungen für SMOOTHMenubar
			- Fehlerkorrektur beim Umgang mit SMOOTHClient Objekten
- titlebar.cpp		- Anpassungen für SMOOTHMenubar
- menu.cpp		- Vervollständigung der AddMenuEntry() und RemoveMenuEntry() Funktionen
- menuentry.cpp		- Anpassung an Änderungen in menu.cpp
- recarray.cpp		- Fehler in AddEntry(t, int) behoben

29.12.99 16:56 - smooth alpha 0.1.4.0

- Optimierungslevel wieder auf 6 gesetzt, dafür Architektur auf i568 heruntergesetzt

28.12.99 20:13 - smooth alpha 0.1.3.1

- window.cpp		- Abarbeitung der WM_ACTIVATEAPP (SS_APPTOPMOST) Message korrigiert

28.12.99 15:44 - smooth alpha 0.1.3.0

- client.cpp		- SMOOTHClient Objekt integriert
- window.cpp		- 3 neue Fensterstile: SS_MODAL - Fenster bleibt innerhalb der Anwendung aktiv, SS_SYSMODAL - bleibt immer aktiv, SS_APPTOPMOST - bleibt innerhalb der Anwendung oben
			- Unterstützung für Clientbereiche
- menu.cpp		- SMOOTHMenu Objekt integriert
- menuentry.cpp		- SMOOTHMenuEntry Objekt als Subklasse von SMOOTHMenu integriert

27.12.99 22:10 - smooth alpha 0.1.2.5

- Todo und globals.txt upgedatet

27.12.99 20:38 - smooth alpha 0.1.2.4

- window.cpp		- Wenn kein Maximierungsbutton existiert kann die Fenstergröße jetzt nicht mehr verändert werden
			- Unterstützung für Icons
			- Fenstertitel kann jetzt geändert werden
- titlebar.cpp		- Unterstützung für Icons
- stk.cpp		- Fehler behoben, der das exportieren von Funktionen verhinderte

27.12.99 19:16 - smooth alpha 0.1.2.3

- window.cpp		- Trennbalken integriert
- titlebar.cpp		- Benutzt jetzt intensiver Farbkonstanten

- Neue Toolkit Version integriert

27.12.99 18:57 - smooth alpha 0.1.2.2

- window.cpp		- nOfWindows in nOfActiveWindows umbenannt und In- bzw. Dekrementierungsmodus verändert
			- Programm entfernt sich nun auch bei mehreren Fenstern problemlos aus der Taskliste (nein, ich meine nicht Taskleiste!!!)

27.12.99 18:42 - smooth alpha 0.1.2.1

- statusbar.cpp		- SMOOTHStatusbar Objekt integriert
- window.cpp		- Anpassungen für SMOOTHStatusbar

27.12.99 16:59 - smooth alpha 0.1.2.0

- titlebar.cpp		- SMOOTHTitlebar Objekt integriert
- container.cpp		- Register und Unregister Funktionen jetzt virtuell
- window.cpp		- Anpassungen für SMOOTHTitlebar
			- Eigene Register und Unregister Funktionen
- application.cpp	- Eigene Register und Unregister Funktionen
- stk.cpp		- Neue Funktion GetSMOOTHWindow(int) (by handle aka index)
			- Neue Funktion Affected(SMOOTHObject *, RECT &) - prüft, ob sich das Objekt im Bereich von RECT befindet

26.12.99 18:08 - smooth alpha 0.1.1.0

- Versionsnummer auf 0.1 erhöht, da die DLL jetzt einsetzbar ist
