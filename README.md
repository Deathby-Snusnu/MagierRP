# Readme

## Aktueller Quellstand: 0.2.7 (unveröffentlicht)

Optionale persönliche Textpriorität pro Charakter/App: `/mrp personal chance [0-100]` (ohne Zahl: Status). 100 = persönliche Pools bevorzugen und bisherige Standard-Fallbacks (voreingestellt), 0 = nur Standard, 1–99 = gewichtete Quellenwahl mit Rückfall auf die jeweils andere verfügbare Quelle. Gilt jeweils für normale RP-Texte, Ambient und innerhalb des bestehenden MusicRP-Zufallschecks. Vorhandene lokalisierte und ältere persönliche Pools bleiben unverändert; keine Migration, keine Charakternamen, kein neuer Chat-Ausgabeweg. Die Priorität ist keine zusätzliche Chat-Auslösewahrscheinlichkeit.

## Historischer Quellstand: 0.2.6 (unveröffentlicht)

Persönliche Ambient- und MusicRP-Texte verwenden weiterhin die bestehenden, charaktergebundenen `personalTextsByLocale`-Pools. Ambient: `AMBIENT_DEFAULT`. MusicRP: `MUSIC_<ZAUBERSCHLÜSSEL>` nach bestandenem bestehendem MusicRP-Aktivierungs- und Zufallscheck. Reguläre persönliche Zaubertexte behalten Vorrang; fehlende oder ungültige persönliche Sonderpools fallen auf die bisherigen Sammlungen zurück. Kein neuer automatischer Chatversand, keine Migration und keine fest verdrahteten Charakternamen.

Für Ambient und MusicRP im RPTextStudio (ab 2.3.0 über „Persönliche Texte“ als neue lokalisierte persönliche Schlüssel anlegbar):

- `AMBIENT_DEFAULT`: eigene Ambient-Pooltexte in der gewählten RP-Ausgabesprache.
- `MUSIC_FIREBALL` (Beispiel): eigener MusicRP-Pool für einen bestehenden Zauberschlüssel, nur bei aktiviertem MusicRP und erfolgreicher Zufallsprüfung. Normale persönliche Zaubertexte bleiben vorrangig.
- Ambient-Texte ohne Zielplatzhalter; MusicRP-Texte ebenfalls ohne Ziel-/Begleiterplatzhalter. `%%` ergibt ein Prozentzeichen. Sternchen-Emotes nutzen den bestehenden Ausgabeweg.
- Die Sonderpools sind in der bestehenden persönlichen Schlüsselsammlung gespeichert und können über deren gewöhnliche manuelle Textfunktion weiterhin ausdrücklich aufgerufen werden. Keine automatische neue Chat-Ausgabe. Leere/ungültige Pools oder nicht ausgewählte Sprachen ändern nichts an der Standardauswahl.

## Historischer Quellstand: 0.2.5 (unveröffentlicht)

Charaktergebundene RP-Texte: optionales, sprachbezogenes `personalTextsByLocale` in der bestehenden `MagierRP_CharacterDB` (deDE/enUS/frFR). Gültiger persönlicher Pool der aktuellen RP-Ausgabesprache hat Vorrang, danach vorhandener sprachunabhängiger `personalTexts`-Pool und die reguläre Textauswahl. Keine Migration oder Löschung der alten Daten; fehlende/ungültige neue Pools fallen zurück. Keine automatische Chat-Ausgabe. Editor-Verwaltung und Live-Abnahme folgen separat.

### Sprachbezogene persönliche Textpools

Bei geschlossenem WoW die charakterbezogene SavedVariables-Datei zunächst sichern. Optionaler zusätzlicher Eintrag innerhalb der vorhandenen DB (Beispiel, keine vollständige Datei):

```lua
personalTextsByLocale = {
    deDE = { FIREBALL = { "Mein eigener RP-Text." } },
    enUS = { FIREBALL = { "My own RP line." } },
    frFR = { FIREBALL = { "Mon texte RP." } },
},
```

Flache Listen oder `ziel`/`gruppe`-Pools; `%s` nur bei erlaubtem Ziel, `%%` für Prozentzeichen. Ungültige Zeilen (Steuerzeichen, Chat-Markup, fehlendes Ziel, leer oder über 255 Bytes) werden bei der neuen Auswahl übersprungen. Alte Pools bleiben sprachunabhängig und unverändert. `list` des jeweiligen AddOns enthält die Schlüssel der aktuellen Ausgabesprache und alte persönliche Schlüssel. Persönliche Ambient-/MusicRP-Poolverwaltung und Ergänzungsmodus folgen später.


## Historischer Quellstand: 0.2.4 (unveröffentlicht)

Sprachharmonisierung (RPAddOns #30): individuelle lokale Hilfe-, Status-, Debug-, Listen- und Fehlermeldungen nach Client-Sprache DE/EN/FR, einschließlich vorhandener Warn-/Fehlerpfade. Technische Kennungen, Befehlsgrammatik und RP-Ausgabesprache bleiben unabhängig. Keine Änderung an RP-Texten, Chatversand, Zaubererkennung, Makros oder SavedVariables. Quiet Login unverändert. Automatisierte Tests; Live-Abnahme offen.

## Historischer Quellstand: 0.2.3 (unveröffentlicht)

Quiet Login: optionaler, charakterbezogener Modus über RPChatMod; nur Login-Zeilen fremder Klassen werden unterdrückt. Ohne kompatibles RPChatMod, bei unbekannter Klasse oder deaktivierter Einstellung bleibt die Meldung sichtbar. Warnungen und Fehler bleiben immer sichtbar. Keine Änderungen an RP-Texten, Chatversand oder Makros. Live-Abnahme offen.

## Historischer Quellstand: 0.2.2 (unveröffentlicht)

Einheitliche lokale Lade-, Hilfe- und Statusmeldungen (RPAddOns #30). Eine Login-Zeile mit TOC-Version (moderne/Legacy-API, sonst ?), Klassenfarbe, geladen/inaktiv und tatsächlichem Hilfebefehl. DE/EN/FR für Login und gemeinsame Status-/Debug-Texte nach Client-Sprache; RP-Ausgabesprache unabhängig. Standalone-Helfer, keine neue Abhängigkeit oder Änderung an Chatversand, RP-Texten, SavedVariables oder Makros. Ältere individuelle Diagnose-/Fehlermeldungen bleiben in ihrer bisherigen Sprache. Prüfen im Live-Client steht aus.

## Historischer Quellstand: MagierRP 0.2.1

- Neue manuelle RP-Schlüssel `POLYMORPH_PIG` und `POLYMORPH_TURTLE` mit jeweils zielbezogenem und zielfreiem Pool sowie drei eigenen Stimmen für jedes der zehn Volksprofile (DE/EN/FR).
- `POLYMORPH_COW` gibt keine Schaf- oder Wolltexte mehr aus. `POLYMORPH` bleibt für die Schaf-Variante und vorhandene Makros erhalten.
- 75 allgemeine RP-Schlüssel (69 Zauberkatalog inkl. historischer/neutraler RP-Pools, sechs zusätzliche Erzählaktionen), 690 Rassen-/Schlüsselpools je Sprache. Keine neuen automatischen Chat-Ausgaben.
- `FROST_BLAST`, `DETECT_MAGIC`, `FELFIRE`, `PORTAL_DALARAN` und allgemeine Reise-/Mana-Schlüssel bleiben als bisherige manuelle RP-Pools erhalten; siehe [Zauberaudit](docs/SPELL_KEY_AUDIT.md). Die aktuell gelernte Fähigkeit und ihren Client-Namen vor dem /cast prüfen.
- TOC 16001, Version 0.2.1; kompatible SavedVariables. Für variantengenaue numerische Auflösung ist der zugehörige RPChatMod-Registry-Stand erforderlich.

## Historischer Quellstand: MagierRP 0.2.0

Erste redaktionelle Inhaltswelle: FIRE_BLAST, ICE_BLOCK, ARCANE_BLAST, POLYMORPH, BLINK und PORTAL wurden für alle zehn bestehenden Volksprofile in DE/EN/FR individuell neu verfasst. Die 670 Rassen-Fähigkeit-Pools je Sprache bleiben erhalten; keine neuen Zauberschlüssel, Cast-Zuordnungen, Zielregeln oder Chatpfade. 60 historische, im Hauptbranch fehlende Referenzzeilen je Sprache aus racial_spell_revisions.tsv wurden in FIREBALL, FROSTBOLT und ARCANE_MISSILES des jeweiligen Volks wiederhergestellt. Außerdem 14 ortsspezifische Portal-/Teleport-Schlüssel, POLYMORPH_COW und sechs manuelle Studienaktionen mit jeweils zwei neuen Varianten pro Sprache; alle elf Ambient-Pools vertieft und je zwei fehlende EN/FR-Varianten pro Pool ergänzt (44 zusätzliche Übersetzungen). Weitere Vorlagen außerhalb der sechs Rassenschlüssel sowie Ingame-Abnahme bleiben offen.

## Aktueller Quellstand

`AUTO` verwendet bei solitärem SAY dieselbe zentrale RPChatMod-Sprachauswahl wie festes SAY. Gruppenkanäle und Emotes erhalten keine Sprach-ID. Ohne RPChatMod bleibt der Clientstandard erhalten.

Gemeinsame Konsolenhilfe, Status und Debug, `racial 0-100` und lesende Einstellungsabfragen für chance, cooldown, racial, language/lang und channel. Diagnose bleibt lokal; keine neuen Events oder Chat-Automatik. Bestehende Makros und Einstellungen bleiben erhalten.

Damals deklarierte die TOC Version `0.2.0` und Interface `16001`. Ambient-Timer merken Texte nur vor; Chat-Ausgaben erfolgen nach einer bewussten RP-Aktion. Die moderne Chat-API wird bevorzugt. Ingame-Abnahme und Release bleiben separat.

### Persönliche Texte (0.1.7)

Charakterbezogene `MagierRP_CharacterDB.personalTexts`-Pools haben Vorrang vor MusicRP, Rassen- und Standardtexten. Beispiel (SavedVariables bei beendetem Spiel bearbeiten, vorher sichern):

```lua
personalTexts = {
    FIREBALL = { ziel = {"Feuer fuer %s!"}, gruppe = {"Feuer bereit!"} },
    ICE_BLOCK = {"*friert ein.*"},
    PRIVATE_NOTE = {"Eine eigene Szene."},
},
```

Flache Listen und strukturierte Pools sind möglich. `%s` wird nur für ein gültiges, zur Fähigkeit passendes Ziel ersetzt; `%%` ist ein Prozentzeichen. Ungültige Zeilen werden übersprungen; ohne brauchbare persönliche Zeile greifen die bestehenden Textpools. Eigene Schlüssel erscheinen in `/mrp list` und sind manuell aufrufbar. Die vorhandenen Klassen-, Chance-, Cooldown- und Ambient-Regeln bleiben erhalten. Die Pools sind pro Charakter, nicht pro Sprache. RPTextStudio-Oberfläche und Ingame-Abnahme werden separat geprüft.

### Ambient-Steuerung (0.1.6)

| Befehl | Funktion |
| --- | --- |
| `/mrp ambient` oder `/mrp ambient test` | Manueller Test, auch bei deaktiviertem Ambient |
| `/mrp ambient on\|off` | Automatische Vormerkungen aktivieren oder deaktivieren |
| `/mrp ambient status` | Einstellungen und Vormerkung anzeigen |
| `/mrp ambient chance 0-100` | Wahrscheinlichkeit einstellen |
| `/mrp ambient interval MIN MAX` | Intervall 30 bis 7200 Sekunden |
| `/mrp ambient combat on\|off` | Ambient im Kampf erlauben oder sperren |

Einstellungsänderungen löschen vorgemerkte Texte und invalidieren alte Timer.
`/mrp lang` ist ein Alias für `/mrp language`. Vorhandene Einstellungen und
Standardwerte bleiben unverändert. Timer versenden keine Chatnachrichten.

## Historischer Quellstand 0.1.4: Mehrsprachige Zauber- und Ambient-Stimmen

In der nächsten Entwicklungsstufe der RP-AddOn-Familie ergänzt `locales/<Sprache>/VoicesExpansion.lua` die bestehenden Textpools **additiv** in `deDE`, `enUS` und `frFR`. Die neue Datei wird erst nach `Texts.lua` und `Ambient.lua` geladen, damit die Tabellen bereits existieren. Eigene Textänderungen bleiben erhalten.

- Fünf Kernfähigkeiten: `ARCANE_BLAST`, `ICE_LANCE`, `POLYMORPH`, `PORTAL`, `FIREBALL`. Je Fähigkeit kommen eine gesprochene Variante und eine beschreibende `*...*`-Geste pro Sprache hinzu.
- Drei charakteristische Volk-Ambient-Pools: Gnome, Menschen, Blutelfen. Je Volk eine neue gesprochene Variante und ein `*...*`-Emote pro Sprache.
- Insgesamt 16 neue Originalzeilen pro Sprache beziehungsweise 48 über die drei Sprachfassungen.
- Keine neuen Event-Listener, keine automatischen Buff-Danksagungen, keine geschützten WoW-UI-Funktionen. Die bestehende Entscheidung über `/say` und `/me` bleibt beim jeweiligen Klassen-AddOn.
- Test: `tests/test_voices_expansion_20261128.py` prüft Schlüssel, Laden, Rassen, Sprachparität und Textlängen. Vor Ingame-Veröffentlichung CI und praktische Tests ausführen.

**Versionspflege:** Die TOC ist für diese Entwicklung auf `0.1.4` gestellt. Dies ist noch kein Release; RPTextStudio und RPAddOns müssen beim späteren Merge/Update die neuen Dateien und diese Version berücksichtigen.

## Version 0.1.3: kreative MusicRP-Texte und RPTextStudio-Updates

Acht neue, selbst verfasste, musikalisch inspirierte Sprech-/Emote-Paare in **deDE**, **enUS** und **frFR**. Songtitel und Künstler dienen ausschließlich als interne Inspirationsmetadaten; die Chat-Ausgabe verwendet keine übernommenen Lyrics. Die normalen Text-, Rassen- und Ambient-Pools bleiben erhalten, MusicRP ist **standardmäßig deaktiviert**:

```text
/mrp music on
/mrp music chance 15
/mrp music status
/mrp music off
```

Der normale Textchance-/Cooldown-Filter bleibt wirksam. Die Version ist in `MagierRP.toc` von **0.1.2** auf **0.1.3** erhöht, die neue `music/MusicRP.lua` steht in der TOC-Ladeliste. **RPTextStudio:** Im Entwicklungskanal wird eine neuere numerische TOC-Version auf `main` erst *nach dem Merge* erkannt. Für den stabilen Kanal ist zusätzlich ein **GitHub-Release mit Tag `v0.1.3`** erforderlich, dessen enthaltene TOC ebenfalls `0.1.3` ausweist. Ein Pull Request allein aktualisiert keinen Release; vor dem Merge/Release die Tests kontrollieren. Lokale Änderungen vor der Update-Installation sichern und die Installationsvorschau beachten.

## Magier RP

## Neue freie RP-Aktionen (0.1.2)

Diese sechs manuellen Textaktionen ergänzen das bestehende Zauberbuch,
stehen aber **nicht für trainierbare WoW-Fähigkeiten**:

- `ARCANE_RESEARCH`
- `LEYLINE_SENSE`
- `WAND_MAINTENANCE`
- `PORTAL_ETIQUETTE`
- `REAGENT_PREPARATION`
- `SPELLBOOK_STUDY`

Jeder Schlüssel hat eigenständige gesprochene Texte und /me-Handlungen
in Deutsch, Englisch und Französisch. Alte RP-Makros, persönliche
Texte und gespeicherte Einstellungen bleiben unverändert.

MagierRP ist ein eigenständiges WoW-Rollenspiel-AddOn für die Klasse `MAGE`.
Es bietet manuell aufgerufene Zauber- und Ambient-Texte in `deDE`, `enUS`
und `frFR`. Der damalige TOC-Stand war Version `0.1.3`, Interface `16001` und die
charakterbezogene SavedVariable `MagierRP_CharacterDB`.

## Installation

Vorhandene AddOn- und `WTF`-Ordner sichern. Im WoW-Client unter
`Interface\AddOns\MagierRP` die `MagierRP.toc`, `MagierRP.lua` sowie die
Ordner `config`, `core`, `locales` und `music` aus dem Quellprojekt bereitstellen.
Die TOC und alle darin aufgeführten Dateien müssen erhalten bleiben.
Git-Verwaltung, Entwicklungsquellen und Tests gehören nicht in den Spielordner.
Danach WoW neu starten und das AddOn aktivieren.

Im Quellprojekt der Sammlung erzeugt der folgende Befehl ein Laufzeit-ZIP
mit Lizenzhinweisen:

```powershell
.\tools\Package-AddOns.ps1 -AddonName MagierRP
```

Das gemeinsame Installationsskript unterstützt ebenfalls
`-AddonName MagierRP` und eine Vorschau mit `-WhatIf`. RP Text Studio führt
MagierRP in seinem eigenen AddOn-Katalog; dessen Installation verwendet eine
separate Vorschau und Bestätigung.

## Befehle und Makros

| Befehl | Funktion |
| --- | --- |
| `/mrp` oder `/mrp help` | Kurzhilfe anzeigen |
| `/mrp list` | Die fest definierte Liste der Zauberschlüssel anzeigen |
| `/mrp <schlüssel>` | Einen RP-Zaubertext versuchen |
| `/mrp ambient` | Einen Ambient-Text manuell versuchen |

`/magierrp` ist ein Alias für `/mrp`. Slash-Eingaben werden auf
Großbuchstaben normalisiert. `list racial`, `list all` sowie eigene
Slash-Befehle für Chance, Cooldown, Sprache oder Kanal sind nicht
implementiert. Die Liste stammt aus `spellKeys` und wird nicht dynamisch
aus neu angelegten Textpools erweitert.

Ein Makro kann einen Zauber und den Textaufruf verbinden:

```text
#showtooltip Feuerball
/cast Feuerball
/mrp fireball
```

Zaubernamen an den Client anpassen. Der Textaufruf prüft keinen Zaubererfolg.
Als direkte API ist `/run MagierRP.TryText("FIREBALL")` möglich; der
Schlüssel muss zur Schreibweise der Textdaten passen. `TryText` liefert bei
abgeschlossenem lokalem Chat-Aufruf `true`, bei abgelehnter Ausgabe `false`.
Vor dem Login wird der Aufruf abgelehnt. Nur Magier können Texte senden.

## Einstellungen und Textauswahl

Die Standardwerte in `config\Settings.lua` werden pro Charakter in
`MagierRP_CharacterDB` ergänzt:

| Feld | Standard | Bedeutung |
| --- | --- | --- |
| `textChance` | `100` | Wahrscheinlichkeit für einen Textversuch, 0 bis 100 |
| `cooldown` | `0` | Wartezeit zwischen erfolgreichen lokalen Chat-Aufrufen in Sekunden |
| `outputLanguage` | `deDE` | Textsprache `deDE`, `enUS` oder `frFR`; sonst wird Deutsch verwendet |
| `racialTextChance` | `40` | Wahrscheinlichkeit für einen vorhandenen rassenspezifischen Zaubertext, 0 bis 100 |

Das optionale RP Control Center kann Textchance, Textsprache und die
Wahrscheinlichkeit für volkstypische Zaubertexte ändern. MagierRP bietet
keine eigene Kanalauswahl: normale Texte gehen an `SAY`, beidseitig mit
`*` markierte Texte an `EMOTE`. Die Textsprache ist nicht die WoW-Volkssprache.

Ein passender Rassenpool kann den allgemeinen Zauberpool ersetzen.
`%s` wird durch den aufgelösten Namen ersetzt; bei bestimmten unterstützenden
Zaubern wird ein freundliches Ziel oder der eigene Charakter verwendet.
Ein `%%` im Text wird zu einem Prozentzeichen. Die genauen Zielregeln stehen
in `core\Text.lua`.

`/mrp ambient` wählt einen rassenbezogenen oder neutralen Ambient-Pool und
versucht die Ausgabe sofort. Es gibt keinen Ambient-Timer und keine
Intervall- oder Kampf-Einstellungen. Textchance und Cooldown gelten auch
für diesen Aufruf.

## Kompatibilität und Tests

Interface `16001` belegt für sich keine Client-Kompatibilität. Der Versand
verwendet die globale Funktion `SendChatMessage`; das aktuelle Chatmodul
prüft Texte nicht auf die 255-Byte-Grenze, Zeilenumbrüche oder
Chatformatierungszeichen. Eigene Texte deshalb vor der Nutzung prüfen.
Ein lokaler Chat-Aufruf bestätigt keine serverseitige Zustellung.

`tests\test_addon.lua` lädt die TOC in eine isolierte Mock-Umgebung und prüft
Ladeliste, Login, gespeicherte Einstellungen, Sprach- und Zielauflösung,
Rassenpools, Klassenbeschränkung, Chance, Cooldown, Chatkanäle und Slash-Befehle.
Der Test läuft mit Lua 5.1 oder 5.4; `tools\Test-AddOns.ps1` nimmt ihn auf,
wenn das separate MagierRP-Quellverzeichnis vorhanden ist. Das AddOn bleibt
außerhalb der Sammlungskonsistenzprüfung. Ein Test im gewünschten WoW-Client
bleibt zusätzlich erforderlich.

## Lizenz

MagierRP verwendet dieselbe geteilte Lizenzierung wie die anderen
RP-Text-AddOns: **MPL-2.0** für Programmcode, **CC BY-SA 4.0** für kreative
RP-Texte und Übersetzungen. Die SPDX-Kennzeichnungen und Bestandteilhinweise
in den Dateien legen die Zuordnung fest.

Siehe [LICENSE](LICENSE), [LICENSE-CODE](LICENSE-CODE),
[LICENSE-TEXTS](LICENSE-TEXTS), [Lizenzzuordnung](LICENSING.md) und
[Rechte-/Markenhinweise](NOTICE). Bei einer Weitergabe die entsprechenden
Lizenz- und Namensnennungspflichten beachten.
