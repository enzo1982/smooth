ChangeLog for smooth

21.08.00 22:42 - smooth alpha 0.7.37.1

- register.cpp		- vollständig an kleine Schriftarten angepasst
- arrows.cpp		- Unterstützung für kleine Schriftarten verbessert
- i18n.cpp		- neue Variablen
- welsh.cpp		- neue Sprache: Walisisch

- bessere Sprachunterstützung

21.08.00 19:08 - smooth alpha 0.7.37.0

- object.cpp		- Anpassungen und einige neue virtuelle Funktionen für neue API

- Anpassungen an fast allen Objekten

20.08.00 21:54 - smooth alpha 0.7.36.2

- titlebar.cpp		- kleineren Fehler behoben
- server.cpp		- ist jetzt beim Start unsichtbar
- window.cpp		- kleine Anpassungen
- messagebox.cpp	- Anpassungen
- listbox.cpp		- Anpassungen
- combobox.cpp		- Anpassungen

20.08.00 13:54 - smooth alpha 0.7.36.1

- register.cpp		- bessere Anpassung an kleine Schriftarten
- scrollbar.cpp		- bessere Anpassung an kleine Schriftarten
- slider.cpp		- bessere Anpassung an kleine Schriftarten
- editbox.cpp		- bessere Anpassung an kleine Schriftarten
- bitmap.cpp		- vollständige Anpassung an kleine Schriftarten
- metrics.cpp		- neue Variablen

20.08.00 12:39 - smooth alpha 0.7.36.0

- stärkere Objektorientierung (Anwendungen sind Objekte) wie in KDE
- zahlreiche Änderungen zur Anpassung an neue API

16.08.00 16:59 - smooth alpha 0.7.35.1

- window.cpp		- neue Funktion: SetPositionFlag(HWND);
- server.cpp		- ist jetzt eine smooth Anwendung
- winapp.cpp		- neue Funktion: SMOOTHFreeResources();
- sessionmanagement.cpp	- ist jetzt multithreaded

- Neue Resource: IDB_ICON
- Neue Resource: IDI_ICON

16.08.00 12:27 - smooth alpha 0.7.35.0

- server.cpp		- ist jetzt multithreaded
			- Erweiterungen
- winapp.cpp		- Meldung, wenn Verbindung zum Server fehlschlägt
			- ruft jetzt automatisch wnd->Show() auf
- sessionmanagement.cpp	- Erweiterungen

14.08.00 16:13 - smooth alpha 0.7.34.0

- server.cpp		- smooth Server für Sessionmanagement hinzugefügt

13.08.00 22:23 - smooth alpha 0.7.33.0

- neues Verzeichnis: tools für smooth server
- IOLib auf Version 3.0-pre1 upgedatet
- mpTrace aktualisiert
- FSTools aktualisiert

11.08.00 12:37 - smooth alpha 0.7.32.0

- IOLib auf Version 2.9.6.0 upgedatet
- mpTrace aktualisiert
- FSTools aktualisiert

10.08.00 14:26 - smooth alpha 0.7.31.0

- window.cpp		- Vollständige Anpassung an klein/große Schriftarten
- progressbar.cpp	- Vollständige Anpassung an klein/große Schriftarten
- divisionbar.cpp	- Vollständige Anpassung an klein/große Schriftarten
- listbox.cpp		- Vollständige Anpassung an klein/große Schriftarten
- metrics.cpp		- neue Variablen

- Kit Includes sind jetzt im Unterverzeichnis smooth

09.08.00 20:01 - smooth alpha 0.7.30.0

- filedlg.cpp		- gibt jetzt absoluten Dateinamen zurück
- activearea.cpp	- Vollständige Anpassung an klein/große Schriftarten
- checkbox.cpp		- Vollständige Anpassung an klein/große Schriftarten
- optionbox.cpp		- Vollständige Anpassung an klein/große Schriftarten
- groupbox.cpp		- Vollständige Anpassung an klein/große Schriftarten
- button.cpp		- Vollständige Anpassung an klein/große Schriftarten
- text.cpp		- Vollständige Anpassung an klein/große Schriftarten
- hyperlink.cpp		- Vollständige Anpassung an klein/große Schriftarten
- metrics.cpp		- neue Variablen

- Status Log eingeführt
- FSTools auf Version 0.1.3.0 upgedatet

07.08.00 21:16 - smooth alpha 0.7.29.1

- Toolkit upgedatet
- Setup upgedatet

07.08.00 15:47 - smooth alpha 0.7.29.0

- Nutzung von mpString fast überall - erhöht möglicherweise Stabilität und Speichersicherheit
- mpString ist jetzt Bestandteil der libsmooth.a

06.08.00 20:22 - smooth alpha 0.7.28.1

- dialogproperties.cpp	- neue Variable: dir
- filedlg.cpp		- Title ist jetzt string statt char *
- dirdlg.cpp		- Title ist jetzt string statt char *
- fontdlg.cpp		- Title ist jetzt string statt char *
- messagebox.cpp	- text kann jetzt auch NULL sein

06.08.00 16:06 - smooth alpha 0.7.28.0

- treeview.cpp		- Funktionierende PaintTree() Funktion
			- Funktionen: AddEntry(...) und RemoveEntry(int) entfernt
- tree.cpp		- Add- und Remove-Funktionen aus TreeView übernommen
			- Add-Funktion übernimmt jetzt zusätzliche bool Variable, die angibt ob der Tree geöffnet ist

05.08.00 20:48 - smooth alpha 0.7.27.1

- combobox.cpp		- Fehler behoben, der dazu führte, dass procs nicht ausgeführt wurden
- filedlg.cpp		- jetzt funktionsfähig
- list.cpp		- neue Funktion: GetSelectedEntryName()
			- neue Funktion: Cleanup()

- FSTools auf Version 0.1.2.1 upgedatet
- Geometrische Verbesserungen an den Dialogen

05.08.00 18:38 - smooth alpha 0.7.27.0

- listbox.cpp		- Fehler #0011 behoben
- dialogproperties.cpp	- neue Klasse: kapselt Dialogeigenschaften
- dialogs.cpp		- Anpassungen an SMOOTHDialogProperties

- alle Dialoge übernehmen jetzt SMOOTHDialogProperties als einzigen Parameter

04.08.00 20:28 - smooth alpha 0.7.26.1

- combobox.cpp		- verhält sich jetzt wie Windows ComboBox
- filedlg.cpp		- Erweiterungen

- Toolkit upgedatet

04.08.00 12:39 - smooth alpha 0.7.26.0

- Progressive Setup auf Version 0.0.4.1 upgedatet
- mpString auf Version 0.2.8.2 upgedatet
- FSTools Version 0.1.1.0 integriert

02.08.00 20:03 - smooth alpha 0.7.25.1

- combobox.cpp		- aktiver Eintrag kann jetzt auch ausgewählt werden
- listbox.cpp		- neue Variable: allowreselect

02.08.00 17:33 - smooth alpha 0.7.25.0

- Progressive Setup Dateien upgedatet
- Umwandlung in ein SourceNavigator Projekt

12.07.00 19:26 - smooth alpha 0.7.24.1

- metrics.cpp		- Schriftgröße angepasst

12.07.00 18:54 - smooth alpha 0.7.24.0

- combobox.cpp		- listbox wird jetzt auf NULL überprüft (Fehler #0010)

07.07.00 15:45 - smooth alpha 0.7.23.0

- combobox.cpp		- Hintergrund wird jetzt gesichert und neu gezeichnet (Fehler #0009)
			- Ereignisprozedur vereinfacht
- listbox.cpp		- Ereignisprozedur vereinfacht

06.07.00 18:06 - smooth alpha 0.7.22.0

- combobox.cpp		- dynamische Größenanpassung
- listbox.cpp		- Rechenfehler behoben

05.07.00 14:32 - smooth alpha 0.7.21.1

- window.cpp		- Zeichnet jetzt ganzes Fenster neu, wenn WM_PAINT wParam == 0

05.07.00 12:56 - smooth alpha 0.7.21.0

- bitmap.cpp		- neue Funktion: UpdateBitmap

26.06.00 11:21 - smooth alpha 0.7.20.0

- definitions.cpp	- neue Funktion: KILLPROC gibt bool zurück
- window.cpp		- killproc wird jetzt bei WM_CLOSE ausgeführt
			- Ergebnis von killproc wird ausgewertet
- stk.cpp		- neue Funktion: SMOOTCloseWindow
- titlebar.cpp		- benutzt jetzt SMOOTHCloseWindow

- Dialoge benutzen jetzt SMOOTHCloseWindow
- RecArray upgedatet

19.06.00 13:36 - smooth alpha 0.7.19.0

- colordlg.cpp		- Geschwindigkeitsverbesserungen

18.06.00 17:41 - smooth alpha 0.7.18.0

- winapp.cpp		- drei neue Farbkonstanten für Textfarbe
			- Farben werden jetzt nicht mehr selbst berechnet

- Anpassungen an vielen Objekten
- Toolkit upgedatet

17.06.00 21:17 - smooth alpha 0.7.17.0

- winapp.cpp		- vier neue Farbvariablen hinzugefügt
- window.cpp		- benutzt jetz Standard-Brush

- Farbanpassungen in vielen Objekten
- Toolkit upgedatet

16.06.00 17:43 - smooth alpha 0.7.16.0

- winapp.cpp		- Tracefile ist jetzt NULL
- messagebox.cpp	- Vollständig an kleine Schriftarten angepasst
- metrics.cpp		- neue Variable: METRIC_SMALLFONTSIZE
- window.cpp		- hCursor wird jetzt mit NULL initialisiert

- Anpassungen an kleine bzw. große Schriftarten in vielen Objekten
- IOLib auf Version 2.9.5.0 upgedatet

07.06.00 20:29 - smooth alpha 0.7.15.1

- IOLib auf Version 2.9.4.1 upgedatet
- mpTrace auf Version 0.6.2 upgedatet

07.06.00 17:48 - smooth alpha 0.7.15.0

- window.cpp		- Process() ist jetzt public
- definitions.cpp	- neue Message SM_LOOSEFOCUS
- combobox.cpp		- reagiert jetzt auf SM_LOOSEFOCUS Message (Fehler #0003)
			- sendet SM_LOOSEFOCUS
- editbox.cpp		- reagiert auf SM_LOOSEFOCUS
- listbox.cpp		- sendet SM_LOOSEFOCUS bei WM_LBUTTONDOWN
- menubar.cpp		- sendet SM_LOOSEFOCUS
- iconbar.cpp		- sendet SM_LOOSEFOCUS
- window.cpp		- sendet SM_LOOSEFOCUS

- IOLib auf Version 2.9.4.0 upgedatet

06.06.00 21:05 - smooth alpha 0.7.14.0

- window.cpp		- hCursor Feld von WNDCLASSEX wird jetzt initialisiert (Fehler #0008)

- Kompatibilitätsprobleme mit Windows NT Build 2195 (Windows 2000 Professional) behoben

30.05.00 19:43 - smooth alpha 0.7.13.1

- metrics.cpp		- neue Konstanten
- button.cpp		- vollständige Anpassung an kleine Schriften
			- besitzt jetzt Defaultbreite

30.05.00 15:20 - smooth alpha 0.7.13.0

- IOLib auf Version 2.9.3.0 upgedatet
- mpTrace upgedatet

29.05.00 15:24 - smooth alpha 0.7.12.0

- editbox.cpp		- Returns werden jetzt korrekt gelöscht

28.05.00 15:20 - smooth alpha 0.7.11.1

- editbox.cpp		- einige Anpassungen für Multiline Modus

28.05.00 14:59 - smooth alpha 0.7.11.0

- window.cpp		- WM_GETMINMAXINFO Reaktion durch WM_SETTINGCHANGE ersetzt

26.05.00 19:04 - smooth alpha 0.7.10.0

- mpString upgedatet

22.05.00 22:19 - smooth alpha 0.7.9.0

- window.cpp		- reagiert jetzt auf WM_GETMINMAXINFO Nachricht
- editbox.cpp		- neue Variable currline
			- Variable tsize entfernt
			- Anpassungen
- titlebar.cpp		- maximized is jetzt public

16.05.00 18:25 - smooth alpha 0.7.8.0

- binary.cpp		- Fehler in IsBitSet behoben
- editbox.cpp		- Fehler behoben
			- Multiline Fähigkeit integriert (pre-alpha)

- IOLib upgedatet

05.05.00 17:16 - smooth alpha 0.7.7.0

- editbox.cpp		- erste Anpassungen für Multiline Editboxen
- winapp.cpp		- Tracing deaktiviert

- mpTrace upgedatet
- mpString upgedatet

04.05.00 20:24 - smooth alpha 0.7.6.1

- splashscreen.cpp	- Anzeigeoptionen verändert
			- SMOOTHSplashScreen übernimmt jetzt Prozedur als dritten Parameter
- client.cpp		- optische Verbesserungen

04.05.00 18:20 - smooth alpha 0.7.6.0

- window.cpp		- neue Stilkonstante: SS_NORESIZE
- splashscreen.cpp	- neue Datei: stellt SplashScreens zur Verfügung
- stk.cpp		- neue Funktion: GetSMOOTHSplashScreen

- kleinere Verbesserungen

03.05.00 17:25 - smooth alpha 0.7.5.2

- groupbox.cpp		- weitere Anpassungen
- metrics.cpp		- neue Konstanten
			- kleine Fehler behoben
- popupmenu.cpp		- teilweise Anpassung an kleine Schriftarten
- menu.cpp		- weitere Anpassungen

03.05.00 14:38 - smooth alpha 0.7.5.1

- groupbox.cpp		- vollständige Anpassung an kleine Schriftarten
- hyperlink.cpp		- vollständige Anpassung an kleine Schriftarten
- messagebox.cpp	- Anpassungen an kleine Schriftarten

- Anpassungen an den Beispielen

03.05.00 14:10 - smooth alpha 0.7.5.0

- statusbar.cpp		- vollständige Anpassung an kleine Schriftarten
- client.cpp		- Anpassungen

02.05.00 17:25 - smooth alpha 0.7.4.0

- metrics.cpp		- neue Konstanten
- menubar.cpp		- vollständige Anpassung an kleine Schriftarten
			- optische Verbesserungen
- window.cpp		- Anpassungen
- client.cpp		- Anpassungen
- divisionbar.cpp	- Anpassungen
- iconbar.cpp		- vollständige Anpassung an kleine Schriftarten
			- optische Fehler behoben
- menu.cpp		- vollständige Anpassung an kleine Schriftarten

25.04.00 19:43 - smooth alpha 0.7.3.0

- metrics.cpp		- Variablen werden jetzt exportiert
			- neue Funktion: SMOOTHSetMeasurement()
- lithuanian.cpp	- neue Sprache: Litauisch
- tamil.cpp		- neue Sprache: Tamilisch
- ukrainian.cpp		- neue Sprache: Ukrainisch
- i18n.cpp		- Anpassungen

19.04.00 17:39 - smooth alpha 0.7.2.0

- objectmanager.cpp	- mainObjectManager wird jetzt exportiert
- colordlg.cpp		- Geschwindigkeit optimiert

18.04.00 21:14 - smooth alpha 0.7.1.2

- metrics.cpp		- neue Konstanten definiert
- titlebar.cpp		- Anpassungen an neue Metrics-Definitionen
			- vollständig an kleine Schriftarten angepaßt
- stk.cpp		- Funktion DownscaleSMOOTHIcon() entfernt

- neue mpToolkit eingefügt

18.04.00 15:17 - smooth alpha 0.7.1.1

- window.cpp		- erzeugt jetzt für jede Application eine eigene Fensterklasse
- colordlg.cpp		- Geschwindigkeitsverbesserungen

18.04.00 09:41 - smooth alpha 0.7.1.0

- editbox.cpp		- drei neue Konstanten hinzugefügt: EDB_MULTILINE, EDB_HSCROLL, EDB_VSCROLL

- toolkit.h aus den kit include-Dateien entfernt
- Versionsnummer auf 0.7 erhöht
