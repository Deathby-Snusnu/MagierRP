# MagierRP Zauberschlüssel-Audit (17.12.2026)

Die vorherige Registry basierte auf einer Beta-Referenz vom 03.10.2026. Abgleich mit neueren öffentlich einsehbaren Client-Daten und Patchnotizen, **keine Live-Zauberbuchabfrage**. Existenz im Datensatz bedeutet nicht, dass die Fähigkeit erlernbar ist. Keine Änderung der Ausgabe-Automatik.

| Schlüssel | Ergebnis | Numerische Zuordnung für RPChatMod |
|---|---|---|
| ARCANE_WRATH | Aktives Talent, bereits RP-Pool | 1326079–1326082 (Rang 1–4) |
| COMPREHEND_SCROLL | Magier-Hilfsfähigkeit, erlernbar ab Stufe 6 | 1296017; interne Verarbeitungszauber nicht mappen |
| POLYMORPH | Schaf, Ränge 1–4; alter RP-Befehl unverändert | 118, 12824, 12825, 12826 |
| POLYMORPH_PIG | Schwein, eigener neuer RP-Pool | 28272 (kein Rang) |
| POLYMORPH_TURTLE | Schildkröte, eigener neuer RP-Pool | 28271 (kein Rang) |
| POLYMORPH_COW | Kuh, Textpool korrigiert; Lehrbuch im Datensatz, Bezugsquelle offen | 28270 (kein Rang) |
| CONJURE_WATER | Zusätzlicher Rang 8 in Client-Daten; Erlernbarkeit im Spiel prüfen | 468766 (Rang 8) |
| TELEPORT_DALARAN | Belegt; bereits Registry-ID | 1297659 |
| PORTAL_DALARAN | Kein belegtes Spielerportal nach Dalaran | Keine ID, RP-only/belegoffen |
| DETECT_MAGIC | In Forever entfernt | Keine ID, historischer RP-Pool |
| FROST_BLAST | Im Beta-Update vom 02.11.2026 entfernt | Keine ID, historischer RP-Pool (keine NPC-/Item-IDs) |
| FELFIRE | Spell-Datensatz 24530, kein gesicherter Spieler-Lernweg | Keine ID bis Live-Nachweis |
| CREATE_MANA_GEM, PORTAL, TELEPORT | Allgemeine Sammeltexte, keine eindeutige ID | Konkrete Edelstein-/Orts-Schlüssel für /mrp benutzen; für /cast den erlernten, lokalisierten Zaubernamen verwenden |
| STUDY, ARCANE_RESEARCH, LEYLINE_SENSE, WAND_MAINTENANCE, PORTAL_ETIQUETTE, REAGENT_PREPARATION, SPELLBOOK_STUDY | Manuelle Erzählaktionen | Keine ID |

Alle vorher 56 MAGE-Registry-Familien hatten bereits einen DE/EN/FR-Textpool. Neue Varianten sind unabhängig benannt, damit Pig/Turtle niemals Schaf-Texte ausgeben. Alte manuelle POLYMORPH-Makros bleiben lauffähig; versionsübergreifend für ID-genaue Vorschau die drei zugehörigen Repos aktualisieren. Persönliche Texte werden nicht verändert.

## Referenzen
- [Aktuelles Talent- und Fähigkeitenbuch](https://talentsforever.com/mage) (Arcane Wrath, Comprehend Scroll, Detect Magic entfernt)
- [Arcane Wrath Rang 1](https://www.wowhead.com/forever/spell=1326079/arcane-wrath), [2](https://wow-forever.gg/db/spells/1326080-arcane-wrath/), [3](https://wow-forever.gg/db/spells/1326081-arcane-wrath/), [4](https://wow-forever.gg/db/spells/1326082-arcane-wrath/)
- [Comprehend Scroll](https://db.icy-veins.com/wow-forever/spells/1296017), [interner Verarbeitungszauber](https://www.wowhead.com/forever/spell=1310030/comprehend-scroll)
- [Schwein](https://bindonforever.com/spell/28272), [Schildkröte](https://bindonforever.com/spell/28271), [Kuh](https://db.icy-veins.com/wow-forever/spells/28270), [Lehrbuch](https://foreverdb.net/item/4144-tome-of-polymorph-cow)
- [Conjure Water 8](https://wow-forever.gg/db/spells/468766-conjure-water/)
- [Beta-Patchnotizen 02.11.2026](https://talentsforever.com/hotfixes/2026-11-02), [Felfire-Datensatz](https://db.icy-veins.com/wow-forever/spells/24530), [Reisezauber im Client-Build 71346](https://www.60.tools/spellbook/mage)
