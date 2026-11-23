ChangeLog for smooth

07.02.00 11:27 - smooth alpha 0.5.12.0

- scollbar.cpp		- neues Objekt - eine Scrollbar, die schon lange gefehlt hat
- slider.cpp		- lässt sich jetzt durch einfachen Klick auf den Sliderbereich verschieben

06.02.00 14:12 - smooth alpha 0.5.11.2

- editbox.cpp		- einige Fehler im Verhalten behoben; jetzt vollständig, bis auf Markierungen

06.02.00 12:14 - smooth alpha 0.5.11.1

- editbox.cpp		- Änderungen im Verhalten - allerdings immernoch sehr fehlerhaft

06.02.00 11:40 - smooth alpha 0.5.11.0

- window.cpp		- neue Funktionen, um das Icon festzulegen; erlaubt es eine Iconresource zu laden

05.02.00 17:41 - smooth alpha 0.5.10.4

- editbox.cpp		- Viele Änderungen im Verhalten

05.02.00 16:35 - smooth alpha 0.5.10.3

- stk.cpp		- ist jetzt long long kompatibel
- container.cpp		- Fehler in RequestObject behoben

05.02.00 12:06 - smooth alpha 0.5.10.2

- text.cpp		- Fehler im Konstruktor behoben
- application.cpp	- Fehler in UnregisterObject behoben
- stk.cpp		- neue Funktion GetSMOOTHApplication()
- window.cpp		- PeekProc und MessageProc wird nicht mehr ausgeführt, wenn ein PopupMenu aktiv ist
- version.rc		- Änderungen bei der Speicherung der Versionsnummer

- alle Objekte deregistrieren sich jetzt selbst, falls der Programmierer das nicht tut

05.02.00 11:27 - smooth alpha 0.5.10.1

- editbox.cpp		- Fehler behoben, der das erste Zeichen verschluckte

- mpString auf Version 0.2.2.0 aktualisiert

05.02.00 11:07 - smooth alpha 0.5.10.0

- arrows.cpp		- Fehler behoben

- Abstürze unter Windows 9x behoben

04.02.00 22:05 - smooth alpha 0.5.9.1

- editbox.cpp		- Fehler beim Umgang mit Strings behoben
- layer.cpp		- Importierungsfehler behoben
- object.cpp		- Importierungsfehler behoben

04.02.00 18:03 - smooth alpha 0.5.9.0

- button.cpp		- Anpassungen an string Klasse
- editbox.cpp		- neue Funktion GetText();
- object.cpp		- Handles sind jetzt long long
			- text ist jetzt string
- container.cpp		- Anpassungen an long long Handles
- resources.rc		- neue Datei - hält alle Resourcen zusammen

- editbox.cpp enthält einen Fehler, der dafür sorgt, dass das erste Zeichen, wenn es weggescrollt wird 'vergessen' wird

03.02.00 20:42 - smooth alpha 0.5.8.0

- editbox.cpp		- benutzt jetzt string statt char *; dadurch konnten einige Fehler behoben werden

- neue Bibliothek mpString hinzugefügt

02.02.00 16:13 - smooth alpha 0.5.7.0

- editbox.cpp		- text wird jetzt nicht mehr gelöscht, sondern auf NULL gesetzt

- IOLib auf Version 2.0 upgedatet

23.01.00 19:40 - smooth alpha 0.5.6.0

- editbox.cpp		- Änderungen im Verhalten, die allerdings noch nicht richtig funktionieren

- mpTrace auf Version 0.5.2 aktualisiert
- smooth stürzt u.U. unter Windows 9x ab. Läuft unter Windows 2000 (Beta 3) stabil

16.01.00 20:43 - smooth alpha 0.5.5.2

- zusätzliche Objekte einer smooth Anwendung müssen jetzt smoothx.h aufnehmen (nicht smooth.h)

16.01.00 20:29 - smooth alpha 0.5.5.1

- definitions.cpp	- Weitere Konstanten werden jetzt exportiert
- menu.cpp		- NULLMENU wird jetzt exportiert

16.01.00 20:16 - smooth alpha 0.5.5.0

- definitions.cpp	- NULLPROC wird jetzt exportiert

15.01.00 11:06 - smooth alpha 0.5.4.0

- editbox.cpp		- Message Handling verbessert
			- Defaultgröße gesetzt

14.01.00 20:46 - smooth alpha 0.5.3.0

- editbox.cpp		- Alle gefundenen Fehler behoben

13.01.00 19:11 - smooth alpha 0.5.2.1

- Sprachunterstützung verbessert (39 weitere Sprachen hinzugefügt)

13.01.00 14:45 - smooth alpha 0.5.2.0

- Viele Fehler aus der letzten Version behoben
- Änderungen an den meisten Dateien

12.01.00 20:36 - smooth alpha 0.5.1.2

- menubar.cpp		- Fehler bei der Abarbeitung der WM_LBUTTONUP Message behoben
- iconbar.cpp		- Fehler bei der Abarbeitung der WM_LBUTTONUP Message behoben

- Neues Beispielprogramm: BeatClock

12.01.00 16:43 - smooth alpha 0.5.1.1

- Neues Beispielprogramm: TestKey

12.01.00 15:50 - smooth alpha 0.5.1.0

- layer.cpp		- Variable visible wird jetzt initialisiert
			- Anpassungen in Hide()
- register.cpp		- erbt jetzt von SMOOTHContainer
			- Layer müssen jetzt registriert werden
			- Anpassungen an neue Verwaltung
- i18n.cpp		- Neuer String "TXT_ERROR_STRINGTYPE"
			- TXT_OBJECTMANAGEREXISTS in TXT_ERROR_OBJECTMANAGEREXISTS umbenannt
- titlebar.cpp		- Fehler bei der Bearbeitung der WM_MOUSEMOVE Message behoben

- Fehler aus Version 0.3.3.4 behoben, scheint jetzt stabil zu laufen
- Versionsnummer auf 0.5 erhöht, da die Kriterien dafür jetzt erfüllt sind
