-- SPDX-License-Identifier: CC-BY-SA-4.0
-- Copyright (c) 2026 Hannes Weichselbaum
--
-- Role-playing dialogue, emote, ambient, and translation text in this
-- file is licensed under the Creative Commons Attribution-ShareAlike
-- 4.0 International License.

local _, addon = ...
addon.localeData.enUS.ambient = {
    GNOME = { "My calculations are almost entirely correct!", "*adjusts a humming arcane detector.*", "Unexpected explosions are simply new data.", "*records a measurement on the sleeve of the robe.*", "The explosion was within statistical tolerance!" },
    HUMAN = { "Discipline is the first lesson of magic.", "*straightens the lines of an arcane glyph.*", "Power without restraint is no art.", "*closes the spellbook with a considered gesture.*", "Even an archmage begins each morning with fundamentals." },
    HIGH_ELF = { "The ley lines remember ages long gone.", "*listens to the whisper of ancient magic.*", "Patience is rarer than power.", "*smooths an ancient spellbook page with reverence.*", "Even stars fade before the memory of magic." },
    BLOODELF = { "Precision is the purest elegance.", "*arranges glowing crystals with care.*", "A crude spell offends the senses.", "*critically examines the symmetry of a spell circle.*", "Arcane practice calls for grace and impeccable composure." },
    NIGHTELF = { "The stars remember every careless spell.", "*watches moonlight flicker between leaves.*", "Old power demands older wisdom.", "*draws a silvery sign upon the forest floor.*", "The forest forgets no careless spell." },
    UNDEAD = { "My hands are cold, but my formulas remain sound.", "*dusts off an ancient spellbook.*", "Even death cannot interrupt a good study session.", "*studies a floating spark with dry interest.*", "My concentration has been remarkably steady since my last breath." },
    TROLL = { "The ancestors know paths no book contains.", "*traces an old symbol in the dust.*", "Listen to the spirits before you weave.", "*carefully examines a bundle of labelled talismans.*", "Magic without respect for the spirits is empty." },
    ORC = { "A strong will bends stubborn magic.", "*draws a rune with a steady hand.*", "Strength means knowing when not to cast.", "*presses the fingers together until a spark appears.*", "A good spell requires courage and judgement." },
    DRAENEI = { "Wisdom grows from patience.", "*studies a floating constellation of runes.*", "Let knowledge guide us.", "*arranges the lines of a luminous seal.*", "The light of the stars guides the arcane arts as well." },
    DWARF = { "Good magic ought to survive a spilled ale.", "*taps a suspiciously humming mana stone.*", "I've seen worse formulas and worse beer.", "*scribbles a rune beside an ale stain.*", "A proper spell must withstand a full tankard." },
    NEUTRAL = { "*leafs through a battered spellbook.*", "Mana is finite. My curiosity is not.", "*plucks a glowing spark from the air.*", "One final calculation. Probably.", "*checks the chalk lines of a spell circle.*", "Those who do not know their formulas should not open portals." },
}
