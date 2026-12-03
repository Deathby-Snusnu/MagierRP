-- SPDX-License-Identifier: MPL-2.0
-- Copyright (c) 2026 Hannes Weichselbaum
--
-- This Source Code Form is subject to the terms of the Mozilla Public
-- License, v. 2.0. If a copy of the MPL was not distributed with this
-- file, You can obtain one at https://mozilla.org/MPL/2.0/.

local _, addon = ...
function addon.InitializeDatabase()
    if type(MagierRP_CharacterDB) ~= "table" then MagierRP_CharacterDB = {} end
    addon.db = MagierRP_CharacterDB
    if type(addon.db.personalTexts) ~= "table" then addon.db.personalTexts = {} end
    for key, value in pairs(addon.defaults) do if addon.db[key] == nil then addon.db[key] = value end end
    if type(addon.db.textChance) ~= "number" or addon.db.textChance < 0 or addon.db.textChance > 100 then addon.db.textChance = 100 end
    if type(addon.db.cooldown) ~= "number" or addon.db.cooldown < 0 then addon.db.cooldown = 0 end
    if type(addon.db.racialTextChance) ~= "number" then addon.db.racialTextChance = 40 end
    addon.db.racialTextChance = math.max(0, math.min(100, addon.db.racialTextChance))
    for _, key in ipairs({"ambientEnabled", "ambientInCombat", "musicEnabled"}) do
        if type(addon.db[key]) ~= "boolean" then addon.db[key] = addon.defaults[key] end
    end
    if type(addon.db.musicChance) ~= "number" or addon.db.musicChance ~= math.floor(addon.db.musicChance)
        or addon.db.musicChance < 0 or addon.db.musicChance > 100 then
        addon.db.musicChance = addon.defaults.musicChance
    end
    if type(addon.db.ambientChance) ~= "number" or addon.db.ambientChance < 0 or addon.db.ambientChance > 100 then addon.db.ambientChance = 30 end
    for _, key in ipairs({"ambientMinInterval", "ambientMaxInterval"}) do
        local v = addon.db[key]
        if type(v) ~= "number" or v ~= math.floor(v) or v < 30 or v > 7200 then addon.db[key] = addon.defaults[key] end
    end
    if addon.db.ambientMaxInterval < addon.db.ambientMinInterval then addon.db.ambientMaxInterval = addon.db.ambientMinInterval end
    local channels = {SAY=true,YELL=true,PARTY=true,RAID=true,INSTANCE_CHAT=true,AUTO=true}
    if not channels[addon.db.chatChannel] then addon.db.chatChannel = "SAY" end
end
function addon.NormalizeRace(race)
    race = (race or ""):upper()
    if race == "SCOURGE" then return "UNDEAD" end
    if race == "HIGHELF" then return "HIGH_ELF" end
    return race
end
