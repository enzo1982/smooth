ChangeLog for smooth

11.01.00 19:31 - smooth alpha 0.3.3.4

- register.cpp		- Neues Objekt SMOOTHRegister
- slider.cpp		- Neues Objekt SMOOTHSlider
- editbox.cpp		- Neues Objekt SMOOTHEditBox
- arrows.cpp		- Neues Objekt SMOOTHArrows
- layer.cpp		- Akzeptiert jetzt neue Objekte

- Diese Version ist nicht getestet und wahrscheinlich sehr fehlerhaft!

11.01.00 17:41 - smooth alpha 0.3.3.3

- activearea.cpp	- Defaultgröße definiert

11.01.00 17:28 - smooth alpha 0.3.3.2

- winapp.cpp		- Cursor IDC_LINKHAND wird jetzt korrekt geladen
- activearea.cpp	- Neues Objekt SMOOTHActiveArea
- bitmap.cpp		- Neues Objekt SMOOTHBitmap
- divisionbar.cpp	- Neues Objekt SMOOTHLayerDivisionbar
- hyperlink.cpp		- Neues Objekt SMOOTHHyperlink
- layer.cpp		- Akzeptiert jetzt neue Objekte

11.01.00 11:24 - smooth alpha 0.3.3.1

- groupbox.cpp		- Neues Objekt SMOOTHGroupBox
- text.cpp		- Neues Objekt SMOOTHText
- layer.cpp		- Akzeptiert jetzt neue Objekte
- window.cpp		- Weitere Anpassungen an neue Objektstruktur

11.01.00 09:17 - smooth alpha 0.3.3.0

- layer.cpp		- Nach Bearbeiten einer Message wird die Abarbeitung jetzt abgebrochen
- button.cpp		- Process() gibt jetzt Status zurück
- checkbox.cpp		- Process() gibt jetzt Status zurück
- optionbox.cpp		- Process() gibt jetzt Status zurück

10.01.00 21:54 - smooth alpha 0.3.2.2

- button.cpp		- WM_MOUSEMOVE wird jetzt direkt übergeben

10.01.00 21:46 - smooth alpha 0.3.2.1

- checkbox.cpp		- Verbesserung der Reaktion auf Messages
- optionbox.cpp		- Verbesserung der Reaktion auf Messages

- Objektverwaltungssystem überarbeitet
- Anpassungen an fast allen Header- und Programmdateien

10.01.00 15:09 - smooth alpha 0.3.2.0

- messagebox.cpp	- Verallgemeinerung der SMOOTHButton Benutzung

09.01.00 20:27 - smooth alpha 0.3.1.6

- checkbox.cpp		- neues Objekt SMOOTHCheckbox
- optionbox.cpp		- neues Objekt SMOOTHOptionbox
- layer.cpp		- Anpassungen an neue Objekte
- window.cpp		- Anpassungen an neue Objekte
- popupmenu.cpp		- Anpassungen an neue Objekte

09.01.00 17:56 - smooth alpha 0.3.1.5

- window.cpp		- benutzt jetzt destroyed Variable, um festzustellen, ob Fenster schon zerstört wurde

09.01.00 17:35 - smooth alpha 0.3.1.4

- messagebox.cpp	- MessageBoxen reimplementiert
- window.cpp		- Stay() Funktion wieder verfügbar
- stk.cpp		- Anpassungen an MessageBoxen

09.01.00 15:19 - smooth alpha 0.3.1.3

- button.cpp		- Fehler behoben, der dazu führte, dass sich keine Button Objekte anzeigen ließen
- layer.cpp		- Fehler behoben, der das Registrieren eines Buttons verhinderte

09.01.00 14:56 - smooth alpha 0.3.1.2

- button.cpp		- neues Objekt SMOOTHButton
- layer.cpp		- Anpassungen an SMOOTHButton
- window.cpp		- Anpassungen an SMOOTHButton
- stk.cpp		- Anpassungen an SMOOTHLayer

09.01.00 14:15 - smooth alpha 0.3.1.1

- RecArray auf Version 0.9.2.0 upgedatet

09.01.00 13:49 - smooth alpha 0.3.1.0

- layer.cpp		- Objekt SMOOTHLayer hinzugefügt
- stk.cpp		- Funktion LoadSMOOTHBitmap hinzugefügt
- i18n.cpp		- Neuer String TXT_LAYER

- Versionsnummer auf 0.3 erhöht, da Kriterien für diese Version jetzt erfüllt sind
