# Changelog

## Aktueller Quellstand: 0.2.7 (unveröffentlicht)

Optionale persönliche Textpriorität pro Charakter/App: `/mrp personal chance [0-100]` (ohne Zahl: Status). 100 = persönliche Pools bevorzugen und bisherige Standard-Fallbacks (voreingestellt), 0 = nur Standard, 1–99 = gewichtete Quellenwahl mit Rückfall auf die jeweils andere verfügbare Quelle. Gilt jeweils für normale RP-Texte, Ambient und innerhalb des bestehenden MusicRP-Zufallschecks. Vorhandene lokalisierte und ältere persönliche Pools bleiben unverändert; keine Migration, keine Charakternamen, kein neuer Chat-Ausgabeweg. Die Priorität ist keine zusätzliche Chat-Auslösewahrscheinlichkeit.

## Historischer Quellstand: 0.2.6 (unveröffentlicht)

Persönliche Ambient- und MusicRP-Texte verwenden weiterhin die bestehenden, charaktergebundenen `personalTextsByLocale`-Pools. Ambient: `AMBIENT_DEFAULT`. MusicRP: `MUSIC_<ZAUBERSCHLÜSSEL>` nach bestandenem bestehendem MusicRP-Aktivierungs- und Zufallscheck. Reguläre persönliche Zaubertexte behalten Vorrang; fehlende oder ungültige persönliche Sonderpools fallen auf die bisherigen Sammlungen zurück. Kein neuer automatischer Chatversand, keine Migration und keine fest verdrahteten Charakternamen.

## Historischer Quellstand: 0.2.5 (unveröffentlicht)

Charaktergebundene RP-Texte: optionales, sprachbezogenes `personalTextsByLocale` in der bestehenden `MagierRP_CharacterDB` (deDE/enUS/frFR). Gültiger persönlicher Pool der aktuellen RP-Ausgabesprache hat Vorrang, danach vorhandener sprachunabhängiger `personalTexts`-Pool und die reguläre Textauswahl. Keine Migration oder Löschung der alten Daten; fehlende/ungültige neue Pools fallen zurück. Keine automatische Chat-Ausgabe. Editor-Verwaltung und Live-Abnahme folgen separat.

## Historischer Quellstand: 0.2.4 (unveröffentlicht)

Sprachharmonisierung (RPAddOns #30): individuelle lokale Hilfe-, Status-, Debug-, Listen- und Fehlermeldungen nach Client-Sprache DE/EN/FR, einschließlich vorhandener Warn-/Fehlerpfade. Technische Kennungen, Befehlsgrammatik und RP-Ausgabesprache bleiben unabhängig. Keine Änderung an RP-Texten, Chatversand, Zaubererkennung, Makros oder SavedVariables. Quiet Login unverändert. Automatisierte Tests; Live-Abnahme offen.

## Historischer Quellstand: 0.2.3 (unveröffentlicht)

Quiet Login: optionaler, charakterbezogener Modus über RPChatMod; nur Login-Zeilen fremder Klassen werden unterdrückt. Ohne kompatibles RPChatMod, bei unbekannter Klasse oder deaktivierter Einstellung bleibt die Meldung sichtbar. Warnungen und Fehler bleiben immer sichtbar. Keine Änderungen an RP-Texten, Chatversand oder Makros. Live-Abnahme offen.

## Historischer Quellstand: 0.2.2 (unveröffentlicht)

Einheitliche lokale Lade-, Hilfe- und Statusmeldungen (RPAddOns #30). Eine Login-Zeile mit TOC-Version (moderne/Legacy-API, sonst ?), Klassenfarbe, geladen/inaktiv und tatsächlichem Hilfebefehl. DE/EN/FR für Login und gemeinsame Status-/Debug-Texte nach Client-Sprache; RP-Ausgabesprache unabhängig. Standalone-Helfer, keine neue Abhängigkeit oder Änderung an Chatversand, RP-Texten, SavedVariables oder Makros. Ältere individuelle Diagnose-/Fehlermeldungen bleiben in ihrer bisherigen Sprache. Prüfen im Live-Client steht aus.

## Historischer Quellstand: 0.2.1 (unveröffentlicht)

- Zwei tierformspezifische Verwandlungen in DE/EN/FR mit 42 allgemeinen und 180 rassespezifischen Originalzeilen.
- Falsche Schaf-/Wollvarianten aus dem Kuh-Pool entfernt; vorhandene Schlüssel und persönliche Texte bleiben erhalten.
- Zielprüfung für Schwein/Schildkröte analog Schaf/Kuh; keine Änderungen an Chat-Automatik, Ambient oder SavedVariables.
- Quellen- und Regressionsaudit zu aktiven, historischen, allgemeinen und nicht bestätigten Magier-Schlüsseln.

## Historischer Quellstand: 0.2.0 (unveröffentlicht)

- Sechs zentrale Fähigkeiten in allen zehn bestehenden Rassenprofilen und drei Sprachen neu verfasst: 180 individuelle Rassenpools statt austauschbarer Vorlagen; 180 historische Referenzzeilen in passenden Kernfähigkeiten wiederhergestellt.
- Je zwei zusätzliche Originalvarianten für 14 Portal-/Teleport-Schlüssel, Kuh-Verwandlung, sechs manuelle Forschungsaktionen und alle elf Ambient-Pools je Sprache.
- Je 22 bislang fehlende Ambient-Varianten in EN/FR ergänzt; Mindestumfang sieben Zeilen pro Pool über alle Sprachen abgesichert.
- Alle 670 Rassen-Fähigkeit-Kombinationen je Sprache sowie die 73 allgemeinen RP-Schlüssel bleiben erhalten. Gemessene Obergrenzen für exakte Rassentextduplikate gesenkt. Keine Änderungen an persönlichen Texten, Chat, Events oder Zielauflösung.

## Historischer Quellstand: 0.1.9 (unveröffentlicht)

Historische TOC-Version `0.1.9`.

- AUTO-SAY berücksichtigt RPChatMod wie explizites SAY/YELL, Gruppenkanäle und Emotes bleiben ohne Sprach-ID.
- Regressionstests für Solo, Gruppe, Emotes und die nil-Sprachwahl.

## Historischer Quellstand: 0.1.8 (unveröffentlicht)

- Version `0.1.8` entspricht der TOC.
- Gemeinsame Konsolenhilfe, Status, Debug und lesende Abfragen. Keine Änderung der Textpools oder SavedVariables.

## Historischer Quellstand: 0.1.7 (unveröffentlicht)

Version `0.1.7` entspricht der aktuellen TOC.

- Persönliche SavedVariables-Textpools vor MusicRP und Standardtexten, flache und strukturierte Listen, eigene manuelle Schlüssel.
- Sichere Zielersetzung, Emote- und Längenvalidierung; ungültige Zeilen fallen auf vorhandene Pools zurück.
- Bestehende Daten bleiben erhalten; Regressionstests und Dokumentation ergänzt.

## Historischer Quellstand: 0.1.6 (unveröffentlicht)

Version `0.1.6` entspricht der aktuellen TOC.

- Vollständige Ambient-Konsolensteuerung mit on/off, status, chance, interval, combat und test; bisheriger Kurzaufruf bleibt erhalten.
- Status zeigt Vormerkung und tatsächliche Einstellungen. Reset verwirft alte Timer, deaktivierter Flush verwirft Vormerkung.
- Sprachalias lang ergänzt. Lua-Regressionstests für gültige/ungültige Einstellungen und ausbleibenden Timer-Versand.
- Keine Änderung an Textpools oder vorhandenen Charaktereinstellungen; Ingame-Abnahme ausstehend.

## Historischer Quellstand: 0.1.5 (unveröffentlicht)

Version `0.1.5` entspricht der aktuellen TOC.

- Ambient-Timer merken Texte nur vor; die nächste gültige manuelle RP-Aktion kann den vorgemerkten Text statt der Zauberansage ausgeben. Einstellungswechsel verwerfen alte Timer und Vormerkungen.
- Modernes C_ChatInfo bevorzugt, Legacy-Fallback nur bei fehlender API; Chatkanal, Textlänge und Emote-Markierung validiert.
- Lua-Regressionstests für Timer, manuelle Ausgabe und Chat-Schnittstelle ergänzt. Ingame-Abnahme ausstehend.

## Historischer Quellstand: 0.1.2 (unveröffentlicht)

- Version `0.1.2` entspricht der aktualisierten MagierRP.toc-Datei.

- Sechs eigenständige, manuell nutzbare Magier-RP-Aktionen in deDE/enUS/frFR ergänzt: Forschung, Leylinien, Stabpflege, Portaldisziplin, Reagenzien und Zauberbuchstudium.
- Die bisherigen 67 Zauberschlüssel, rassenspezifischen Texte und SavedVariables bleiben unangetastet; insgesamt jetzt 73 allgemeine Textaktionen.
- Begleitende Python-Regressionstests für Sprachparität und Schlüsselbestand.

## Historischer Quellstand: 0.1.1 (unveröffentlicht)

- Version `0.1.1` entspricht dem derzeitigen `MagierRP.toc`-Stand.

- Zaubertexte für alle 67 Schlüssel in Deutsch, Englisch und Französisch erweitert; häufig wiederholte Fülltexte entfernt.
- Zehn Rassenprofile pro Sprache um zusätzliche zauberspezifische Formulierungen und Emotes erweitert, identische Standardphrasen reduziert.
- Selbst-, Rüstungs-, Beschwörungs- und Flächenzauber nennen keine zufällig ausgewählten Ziele mehr. Direkte Angriffszauber dürfen weiter passende Gegner ansprechen.
- Tests für Zielauswahl, Sprachdatei-Vollständigkeit und rassespezifische Varianten ergänzt.
- Keine Änderung der Zauberschlüssel oder Slash-Befehle.

## Unreleased

- Alle 67 Magier-Zauberschlüssel in deDE, enUS und frFR sprachlich überarbeitet: wiederholte Füllsätze entfernt, neue zauberspezifische Ansprachen und Emotes ergänzt.
- Rassespezifische Zauberstimmen für zehn Völker in den Bereichen Feuer, Frost und Arkane Magie erweitert, ohne Ambient-/Klassentexte anzufassen.
- Umfang der übersetzten Zauberpools an die deutsche Sammlung angeglichen, mit Tests und dokumentierten kreativen Quellen.

## Aktueller Quellstand

- Geteilte Lizenzierung wie bei den anderen RP-Text-AddOns eingeführt:
  MPL-2.0 für Code, CC BY-SA 4.0 für kreative Texte und Übersetzungen.
  Lizenzdateien, Rechtehinweise und SPDX-Kennzeichnungen ergänzt.
- Manuelle Zauber- und Ambient-Aufrufe, dreisprachige Textpools und
  rassenspezifische Zaubertexte sind im vorliegenden Quellcode enthalten.
- Die Lua-Testdatei prüft den TOC-Ladepfad und zentrale AddOn-Verträge in einer
  isolierten Mock-Umgebung; ein echter WoW-Clienttest bleibt erforderlich.
- Entwicklungsquellen unter `development/text_sources` enthalten ergänzende
  Zauber-, Rassen-, Ambient- und Sprachvarianten; sie werden nicht vom AddOn
  selbst geladen.
- Der ursprüngliche TOC-Stand war Version `0.1.0`. Die späteren Änderungen
  werden unter dem aktuellen Quellstand `0.1.1` dokumentiert.

## GitHub-Hauptzweig nach lokalem Stand (2026-10-29)

Die folgenden gemergten PRs sind in GitHub `main` enthalten, aber nicht im
lokalen Quellstand dieses Arbeitsbaums. Sie sind daher nicht als Funktionen
des hier vorliegenden Codes ausgewiesen:

- PR #2 ergänzt die Konsole und erweiterte Slash-Befehle.
- PR #3 ergänzt Ambient-Einstellungen und Timer-Unterstützung für
  RPControlCenter.
- PR #4 zeigt den Hinweis für Nicht-Magier nur einmal beim Login.

## 0.1.0

- Initiales Grundgerüst.
