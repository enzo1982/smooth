ChangeLog for smooth

17.04.00 18:36 - smooth alpha 0.6.28.2

- Änderungen an den kit include-Dateien
- Erweiterungen an der BeatClock

17.04.00 14:50 - smooth alpha 0.6.28.1

- object.cpp		- objinfo ist jetzt protected statt private

- PlugIn Beispiel erweitert
- kit include-Dateien upgedatet

17.04.00 10:26 - smooth alpha 0.6.28.0

- objectinfo.cpp	- neue Funktionen: SetContainerFlag(), SetRegisterFlag();

- Plugin API vollständig integriert

16.04.00 20:50 - smooth alpha 0.6.27.1

- Pluginschnittstelle integriert
- neues Beispiel hinzugefügt: Plugin

16.04.00 17:18 - smooth alpha 0.6.27.0

- nicht benötigte Daten werden jetzt aus der Import Library entfernt

14.04.00 19:44 - smooth alpha 0.6.26.2

- stk.cpp		- neue Funktion: DownscaleSMOOTHIcon() verkleinert ein Icon von 20 auf 16 QPixel
- editbox.cpp		- Darstellungsfehler behoben
- statusbar.cpp		- Darstellungsfehler behoben

14.04.00 18:21 - smooth alpha 0.6.26.1

- metrics.cpp		- neue Datei - enthält Geometriekonstanten
- titlebar.cpp		- benutzt jetzt metrics.cpp
- window.cpp		- (0, 0)-Position von Layern ist jetzt unterhalb der Menüleisten

- Anpassungen an fast allen Dateien

14.04.00 16:39 - smooth alpha 0.6.26.0

- layer.cpp		- Fehler behoben
- treeview.cpp		- Übernimmt jetzt Tree-Namen im Konstruktor
- scrollbar.cpp		- Fehler behoben
- arrows.cpp		- Fehler behoben

13.04.00 20:15 - smooth alpha 0.6.25.1

- object.cpp		- virtuelle Funktion Show() hinzugefügt
			- virtuelle Funktion Hide() hinzugefügt
			- virtuelle Funktion Activate() hinzugefügt
			- virtuelle Funktion Deactivate() hinzugefügt
			- Variable visible (bool) hinzugefügt
			- Variable active (bool) hinzugefügt
- window.cpp		- Anpassungen
			- macht Layer beim registrieren sichtbar
- layer.cpp		- Anpassungen
- editbox.cpp		- Wertet jetzt active Variable aus
- register.cpp		- Layerverwaltung verändert

13.04.00 17:16 - smooth alpha 0.6.25.0

- treeview.cpp		- diverse Erweiterungen
			- neue Funktion: PaintTree()
- treeentry.cpp		- Änderungen in der Verwaltung
			- neue Variable: open (bool) gibt an, ob ein Untereintrag offen ist
			- neue Variable: last (bool) gibt an, ob weitere Einträge folgen
- listentry.cpp		- Änderungen in der Verwaltung
- menuentry.cpp		- Änderungen in der Verwaltung
- tree.cpp		- Anpassungen
- list.cpp		- Anpassungen
- menu.cpp		- Anpassungen

07.04.00 16:53 - smooth alpha 0.6.24.0

- dirdlg.cpp		- neuer Dialog: Verzeichnisauswahl
- fontdlg.cpp		- neuer Dialog: Schriftauswahl
- i18n.cpp		- neue Strings für neue Dialoge

05.04.00 14:35 - smooth alpha 0.6.23.0

- IOLib und mpTrace upgedatet

02.04.00 17:15 - smooth alpha 0.6.22.1

- Jetzt können auch DLLs geschrieben werden, die smooth benutzen. SMOOTHMain() heisst dann SMOOTHEntry(). Sie benötigen smoothdll.h statt smooth.h

02.04.00 12:27 - smooth alpha 0.6.22.0

- mathtools.cpp		- round() Funktion verbessert
- messagebox.cpp	- Fehler bei der Deregistrierung von Buttons behoben

25.03.00 15:33 - smooth alpha 0.6.21.2

- objectproperties.cpp	- hält jetzt 'pos', 'size' und 'orientation' Attribute
- object.cpp		- Attribute entfernt

- Anpassungen an den meisten Objekten

25.03.00 13:53 - smooth alpha 0.6.21.1

- objectproperties.cpp	- hält jetzt 'text' Attribut
- object.cpp		- 'text' Attribut entfernt
			- neue Funktion: GetObjectProperties();

- Anpassungen an fast allen Objekten

25.03.00 13:09 - smooth alpha 0.6.21.0

- objectproperties.cpp	- neue Klasse: enthält Objekteigenschaften
- object.cpp		- benutzt jetzt SMOOTHObjectProperties
- objectmanager.cpp	- Datei object-manager.cpp umbenannt

22.03.00 18:15 - smooth alpha 0.6.20.0

- colordlg.cpp		- Geschwindigkeitsverbesserungen

20.03.00 20:23 - smooth alpha 0.6.19.1

- HTML Dokumente in die Distribution aufgenommen
- neue Strings für Dateidialoge

20.03.00 15:30 - smooth alpha 0.6.19.0

- Setuproutinen hinzugefügt

19.03.00 14:12 - smooth alpha 0.6.18.2

- neue mpString Version integriert

19.03.00 13:13 - smooth alpha 0.6.18.1

- arrows.cpp		- Process() gibt jetzt rval zurück
- filedlg.cpp		- Buttons und Divisionbar hinzugefügt

19.03.00 12:32 - smooth alpha 0.6.18.0

- filedlg.cpp		- neuer Standarddialog: Dateiauswahl
- dialogs.cpp		- Anpassungen an neuen Dialog
- i18n.cpp		- neue Strings hinzugefügt

18.03.00 19:06 - smooth alpha 0.6.17.1

- treeview.cpp		- neues Objekt: TreeView
- objectinfo.cpp	- Anpassungen an neues Objekt
- object.cpp		- Definition OBJ_TREEVIEW hinzugefügt

18.03.00 16:26 - smooth alpha 0.6.17.0

- list.cpp		- neue Funktion SelectEntry()
- listbox.cpp		- scroll wird jetzt nach benutzung ordnungsgemäß gelöscht
			- Paint() ruft jetzt scroll->Paint() auf
			- Process() setzt jetzt rval korrekt
- combobox.cpp		- Implementierung vervollständigt
			- einige Fehler behoben
- scrollbar.cpp		- Process() gibt jetzt rval zurück
- layer.cpp		- Process() arbeitet die Einträge jetzt rückwärts ab

- Änderungen an BeatClock

17.03.00 18:20 - smooth alpha 0.6.16.3

- objectinfo.cpp	- neue Funktion GetContainerFlag()
- stk.cpp		- Fehler in GetSMOOTHLayer() behoben

- Fehler behoben, der dazu führte, dass das Programm nicht ordentlich beendet wurde

17.03.00 16:54 - smooth alpha 0.6.16.2

- menu, list, tree, hyperlink und text auf mpString umgestellt

17.03.00 16:13 - smooth alpha 0.6.16.1

- combobox.cpp		- Implementierung fast vollständig (bis auf Öffnen der ListBox)

- BugList hinzugefügt

17.03.00 15:04 - smooth alpha 0.6.16.0

- list.cpp		- neue Funktion GetSelectedEntry()
- listbox.cpp		- Konstruktor übernimmt jetzt Ereignisprozedur
- combobox.cpp		- Konstruktor übernimmt jetzt Ereignisprozedur

13.03.00 18:54 - smooth alpha 0.6.15.1

- layer.cpp		- benutzt jetzt neue Objekt Schnittstelle
- register.cpp		- benutzt jetzt neue Objekt Schnittstelle
- application.cpp	- benutzt jetzt neue Objekt Schnittstelle
- container.cpp		- benutzt jetzt neue Objekt Schnittstelle
- objectinfo.cpp	- neue Funktion Init()
			- Anpassungen am Header

13.03.00 15:48 - smooth alpha 0.6.15.0

- neue picture Bibliothek eingefügt
- Schriftgrößenberechnung verbessert

12.03.00 20:33 - smooth alpha 0.6.14.2

- binary.cpp		- zwei neue Funktionen: GetBit() und IsBitSet()
- combobox.cpp		- neues Objekt: ComboBox
- layer.cpp		- akzeptiert jetzt ComboBoxen
- object.cpp		- Definition OBJ_COMBOBOX hinzugefügt
- objectinfo.cpp	- Änderungen am Konstruktor
			- neue Funktion: AskContainer()
- listbox.cpp		- Textdarstellung unter Windows 9x verbessert

12.03.00 17:20 - smooth alpha 0.6.14.1

- listbox.cpp		- Objekt fertiggestellt

12.03.00 15:01 - smooth alpha 0.6.14.0

- listbox.cpp		- viele Erweiterungen
- objectinfo.cpp	- neue Klasse - enthält Informationen zu Objekten
- object.cpp		- enthält jetzt Funktionen für ObjectInfo
- color.cpp		- benutzt jetzt round() Funktion
- slider.cpp		- benutzt jetzt round() Funktion
- scrollbar.cpp		- benutzt jetzt round() Funktion

- neue Toolkit Version

10.03.00 17:51 - smooth alpha 0.6.13.1

- mathtools.cpp		- neue Datei - enthält mathematische Hilfsfunktionen
- progressbar.cpp	- einige int-Casts durch round() ersetzt
- listbox.cpp		- Änderungen am Konstruktor
			- Änderungen in Paint() und Process()

10.03.00 17:26 - smooth alpha 0.6.13.0

- color.cpp		- Anpassungen für GCC 2.96
- listbox.cpp		- neues Objekt - ListBox
- layer.cpp		- akzeptiert jetzt ListBoxen
- object.cpp		- Definition für OBJ_LISTBOX hinzugefügt

03.03.00 19:46 - smooth alpha 0.6.12.0

- maori.cpp		- Unterstützung für Maori
- i18n.cpp		- Anpassungen an Maori Unterstützung

- Libraries auf neue Versionen aktualisiert

24.02.00 12:46 - smooth alpha 0.6.11.0

- Anpassungen an GCC 2.96

16.02.00 20:38 - smooth alpha 0.6.10.1

- menubar.cpp		- Unterstützt jetzt Shortcuts (mit & kennzeichnen)

16.02.00 14:37 - smooth alpha 0.6.10.0

- progressbar.cpp	- Aussehen verbessert
			- Option der Wertanzeige integriert
			- Vertikale Progressbar hinzugefügt

15.02.00 11:28 - smooth alpha 0.6.9.0

- progressbar.cpp	- Objekt fertiggestellt

14.02.00 15:33 - smooth alpha 0.6.8.0

- optionbox.cpp		- Fehler in Process() behoben
- progressbar.cpp	- neues Objekt - eine Fortschrittsanzeige
- layer.cpp		- Akzeptiert jetzt Progressbars

- neue Toolkit Version, die jetztverstärkt Binäroperationen benutzt
- neue libPicture Version, die jetzt Inline Funktionen benutzt

13.02.00 19:29 - smooth alpha 0.6.7.2

- colordlg.cpp		- Gibt jetzt oldcolor zurück, wenn auf Fenster schließen geklickt wird
- slider.cpp		- Rundungsfehler behoben
- scrollbar.cpp		- Rundungsfehler behoben
- color.cpp		- Rundungsfehler behoben

13.02.00 18:33 - smooth alpha 0.6.7.1

- colordlg.cpp		- Kleinere Fehler behoben
- tree.cpp		- Fehler in den Header Dateien behoben
- list.cpp		- Basisklasse für Listen hinzugefügt
- listentry.cpp		- Klasse für Einträge in Listen

13.02.00 16:24 - smooth alpha 0.6.7.0

- text.cpp		- Konstruktor verändert
- colordlg.cpp		- Fehler bei der Berechnung der RGB Werte behoben
			- Dialog Fertiggestellt
- editbox.cpp		- Konstuktor übernimmt jetzt Attribut numerisch oder alphanumerisch sowie maximale Länge

- Toolkit upgedatet (neue Version enthält IntegerToString)

12.02.00 20:07 - smooth alpha 0.6.6.2

- window.cpp		- 2 neue Funktionen: RECT GetUpdateRect(); void SetUpdateRect(RECT);
			- Paint(RECT); ist jetzt Paint();
- activearea.cpp	- Anpassungen an Änderungen
- titlebar.cpp		- Anpassungen an Änderungen
- colordlg.cpp		- Benutzt jetzt direkten Speicherzugriff und UpdateRegions
			- Werte können jetzt verändert werden
			- Slider für HSVRGB hinzugefügt
- slider.cpp		- Reagiert jetzt besser auf Wertänderungen
- i18n.cpp		- neue Texte für HSVRGB

12.02.00 12:26 - smooth alpha 0.6.6.1

- popupmenu.cpp		- Fehler behoben

12.02.00 12:12 - smooth alpha 0.6.6.0

- window.cpp		- Fehler behoben
- colordlg.cpp		- Erweiterungen

11.02.00 17:55 - smooth alpha 0.6.5.0

- colordlg.cpp		- Erweiterungen am Dialog

- neue Library libpicture hinzugefügt
- neue Toolkit Version mit Inline Funktionen

10.02.00 19:42 - smooth alpha 0.6.4.0

- color.cpp		- neue Datei - enthält Funktionen zur Farbkonvertierung
- dialogs.cpp		- neue Datei - Aufrufe für Standarddialoge
- colordlg.cpp		- Dialog zur Farbauswahl
- editbox.cpp		- Anpassungen an neue mpString Version
- i18n.cpp		- Strings für Farbauswahldialog hinzugefügt
			- char * durch string ersetzt

- Toolkit upgedatet
- mpString auf Version 0.2.4.0 upgedatet

09.02.00 14:39 - smooth alpha 0.6.3.1

- scrollbar.cpp		- Verbesserungen bei vertikalen Scrollbars

09.02.00 14:18 - smooth alpha 0.6.3.0

- tree.cpp		- Standardklasse für TreeViews
- treeentry.cpp		- Klasse für Einträge in einem TreeView

08.02.00 11:19 - smooth alpha 0.6.2.0

- scrollbar.cpp		- SMOOTHSlider Code in SMOOTHScrollbar integriert

07.02.00 18:43 - smooth alpha 0.6.1.0

- definitions.cpp	- xx_HORZ und xx_VERT Konstanten durch OR_HORZ und OR_VERT ersetzt
- layer.cpp		- Akzeptiert jetzt Scrollbar Objekte
- scrollbar.cpp		- Jetzt vollständig implementiert

- neue Toolkit Version, die jetzt '&' Zeichen erkennt (wichtig für Menüeinträge)
- mpString auf Version 0.2.3.0 upgedatet
- Versionsnummer auf 0.6 erhöht
