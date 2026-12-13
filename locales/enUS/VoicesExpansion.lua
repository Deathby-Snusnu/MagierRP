-- SPDX-License-Identifier: CC-BY-SA-4.0
-- Additive, original mage spell and ambient voices; no event handlers.
local _, addon = ...
local root = addon.localeData.enUS
local function add(existing, texts)
    if type(existing) ~= "table" then return end
    for _, line in ipairs(texts) do
        local found = false
        for _, old in ipairs(existing) do if old == line then found = true; break end end
        if not found then existing[#existing + 1] = line end
    end
end
add(root.texts.ARCANE_BLAST.gruppe, { "The equation holds. The surrounding space may not.", "*pulls four glowing lines together until the air crackles under the strain.*" })
add(root.texts.ICE_LANCE.gruppe, { "A perfect shard of ice needs neither threat nor explanation.", "*turns a wrist and sends a narrow, glittering lance of frost forward.*" })
add(root.texts.POLYMORPH.gruppe, { "The transformation is temporary. The teasing may not be.", "*draws a tiny circle in the air and raises a questioning eyebrow.*" })
add(root.texts.PORTAL.gruppe, { "One at a time through the portal, please. The last group landed in a bookcase.", "*tests the edge of the shimmering passage with a cautious finger.*" })
add(root.texts.FIREBALL.gruppe, { "The burn curve is magnificent. The safety margin is not.", "*breathes upon a glowing rune that swells into a ball of fire.*" })
add(root.ambient.GNOME, { "My experiment is perfectly safe. I asked it twice.", "*quietly hides a smoking coil behind the wizard hat.*" })
add(root.ambient.HUMAN, { "A wise mage knows not only their power but also its limits.", "*arranges formulae carefully by difficulty and risk.*" })
add(root.ambient.BLOODELF, { "Even the smallest rune deserves flawless execution.", "*aligns a crystal until its light rests exactly at the center.*" })

-- Distinct travel, study and transformation voices. Target modes unchanged.
local travelAndStudy = {
    TELEPORT_STORMWIND = {"The scent of bread and sounds of the old town. I can almost hear the coordinates.", "*folds a luminous sketch of the white towers into a single point.*"},
    PORTAL_STORMWIND = {"Stormwind. Please explain to the guards that we did not fall from the sky.", "*lets the outline of the city gates take shape in the passage.*"},
    TELEPORT_IRONFORGE = {"Warm stone, cold mountain air. The temperature difference is accounted for.", "*draws the outline of a mountain hall into a glowing destination rune.*"},
    PORTAL_IRONFORGE = {"Ironforge. Anyone returning with an empty tankard planned the trip badly.", "*opens an arch of light with warm stone shimmering beyond.*"},
    TELEPORT_DARNASSUS = {"Today I trade the dusty road for the rustling of leaves.", "*captures a silvery leaf outline in the teleport rune.*"},
    PORTAL_DARNASSUS = {"Darnassus. Please tread a little more quietly on the far side.", "*raises a green shimmer between the portal runes.*"},
    TELEPORT_DALARAN = {"There are books there that have not yet heard of my latest theory.", "*draws a violet tower outline into a luminous destination point.*"},
    PORTAL_DALARAN = {"Dalaran. The real danger begins in the library shortly before closing.", "*arranges the floating portal signs like pages before a violet threshold.*"},
    TELEPORT_ORGRIMMAR = {"Red walls and dry wind. At least I need not invent a dust spell.", "*gathers a reddish shimmer at the center of the destination glyph.*"},
    PORTAL_ORGRIMMAR = {"The road to the Horde's city is open. Do not forget the gesture of peace.", "*widens the passage until red walls appear in the light.*"},
    TELEPORT_UNDERCITY = {"The horizontal coordinate is correct. The vertical one matters especially this time.", "*checks the depth marker on a greenish destination rune.*"},
    PORTAL_UNDERCITY = {"Undercity. The journey is short; the smell may linger longer.", "*holds a hand near the greenish portal rim and checks the threshold.*"},
    TELEPORT_THUNDER_BLUFF = {"The destination is high. I would rather calculate the elevation again.", "*raises a floating destination marker above the image of a wide plain.*"},
    PORTAL_THUNDER_BLUFF = {"Thunder Bluff. Please do not walk from the exit into the next ravine out of habit.", "*aligns the passage with a wooden platform visible in the light.*"},
    POLYMORPH_COW = {"A remarkable increase in ruminant competence.", "*compares the new horn outline with a sketch in the spellbook.*"},
    ARCANE_RESEARCH = {"If the theory holds, I shall be famous. Otherwise I have an interesting report.", "*writes a large question mark beside a flickering equation.*"},
    LEYLINE_SENSE = {"Something flows down there that has never seen a street map.", "*holds a crystal over two crossing lines of light and listens.*"},
    WAND_MAINTENANCE = {"A loose wand is the shortest route to an unintended experiment.", "*polishes the wand and examines its setting in the light.*"},
    PORTAL_ETIQUETTE = {"Check the destination before entering. Spacetime does not accept complaints.", "*holds up a small map with two labelled portal rims.*"},
    REAGENT_PREPARATION = {"Two identical-looking vials are no proof of identical contents.", "*sorts labelled reagents into separate pouch compartments.*"},
    SPELLBOOK_STUDY = {"The book claims the formula is simple. Easy for the book to say.", "*marks a contradictory paragraph and sets another tome beside it.*"},
}
for key, lines in pairs(travelAndStudy) do
    local entry = assert(root.texts[key],key)
    add(entry.gruppe,lines)
    if entry.ziel and #entry.ziel>0 then add(entry.ziel,lines) end
end
local ambientVoices = {
    GNOME = {"My experiment was not evacuated today. A personal record.", "*counts the undamaged buttons on the gauge and smiles.*"},
    HUMAN = {"The most important question in a lecture is often asked after it ends.", "*places a loose note between two pages of the textbook.*"},
    HIGH_ELF = {"An ancient formula can still ask a new question today.", "*follows the faded ink of an old marginal note.*"},
    BLOODELF = {"The most beautiful sigil is worthless if nobody understands its purpose.", "*aligns two uneven crystals and studies the spaces between them.*"},
    NIGHTELF = {"Knowledge alone cannot prevent old mistakes. That takes memory.", "*gently extinguishes a sigil before it disturbs the grove's darkness.*"},
    UNDEAD = {"My academic career has unfortunately outlasted the biological one.", "*dusts a tome and studies the dust on bony fingers.*"},
    TROLL = {"A rune without a story is just a pretty scratch.", "*turns a talisman and hums a personal rhythm.*"},
    ORC = {"Strength of mind also shows in choosing not to cast.", "*closes the spellbook and silently surveys the surroundings.*"},
    DRAENEI = {"Stars change their places. Our responsibility remains.", "*turns a crystal slowly until two points of light meet.*"},
    DWARF = {"I checked the formula three times. The ale only once, but it was a bigger sip.", "*wipes an ale stain from the edge of a rune sketch.*"},
    NEUTRAL = {"Changing a formula is easier than admitting one does not understand it.", "*lets a point of light hover above a blank page and reflects.*"},
}
for race, lines in pairs(ambientVoices) do add(assert(root.ambient[race],race),lines) end
