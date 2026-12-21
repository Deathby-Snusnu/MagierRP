-- SPDX-License-Identifier: MPL-2.0
-- Copyright (c) 2026 Hannes Weichselbaum
--
-- This Source Code Form is subject to the terms of the Mozilla Public
-- License, v. 2.0. If a copy of the MPL was not distributed with this
-- file, You can obtain one at https://mozilla.org/MPL/2.0/.

local _, addon = ...

-- A missing/invalid setting keeps the historical personal-first behavior.
function addon.GetPersonalTextChance()
    local chance = type(addon.db) == "table" and addon.db.personalTextChance
    if type(chance) ~= "number" or chance ~= chance or chance < 0 or chance > 100
        or chance ~= math.floor(chance) then return 100 end
    return chance
end

-- Selection only: never send chat, bypass a gate or change a pool.
-- In mixed mode, an unavailable preferred source falls back to the other.
function addon.SelectPersonalOrStandard(personal, standard)
    local chance = addon.GetPersonalTextChance()
    if chance == 0 then return standard() end
    if chance == 100 or math.random(100) <= chance then
        local line = personal()
        if line then return line end
        return standard()
    end
    local line = standard()
    if line then return line end
    return personal()
end

-- Multiword command leaves existing custom PERSONAL keys callable.
function addon.HandlePersonalChanceCommand(command, argument, slash)
    if command ~= "personal" then return false end
    local op, value = (argument or ""):match("^%s*(%S*)%s*(.-)%s*$")
    if op:lower() ~= "chance" then return false end
    if type(addon.db) ~= "table" then return true end
    local L = addon.Console.L
    if value ~= "" then
        local chance = tonumber(value)
        if not chance or chance ~= chance or chance < 0 or chance > 100
            or chance ~= math.floor(chance) then
            addon.Notify(L("Benutzung: ", "Usage: ", "Utilisation : ") .. slash .. " personal chance 0-100", "error")
            return true
        end
        addon.db.personalTextChance = chance
    end
    addon.Notify(string.format(L("Persönliche Textpriorität: %d%%", "Personal text priority: %d%%",
        "Priorité des textes personnels : %d%%"), addon.GetPersonalTextChance()))
    return true
end



-- Protected WoW clients may return secret strings for unit names.
-- Use a safe placeholder before comparison or text interpolation.
local function SafeUnitName(unit)
    local name = UnitName(unit)
    if type(issecretvalue) == "function" and issecretvalue(name) then
        return nil -- Never substitute awkward generic target names.
    end
    return name
end

-- Only explicitly targeted spells may name the selected unit. Many mage
-- spells are self-casts or area effects even when an unrelated target exists.
local friendlyTarget = {
    ARCANE_INTELLECT=true, SLOW_FALL=true, REMOVE_LESSER_CURSE=true,
    ARCANE_RESEARCH=true, PORTAL_ETIQUETTE=true,
    DAMPEN_MAGIC=true, AMPLIFY_MAGIC=true,
}
local hostileTarget = {
    FIREBALL=true, FROSTBOLT=true, ARCANE_MISSILES=true, FIRE_BLAST=true,
    PYROBLAST=true, SCORCH=true, COUNTERSPELL=true, POLYMORPH=true,
    ARCANE_BLAST=true, ARCANE_WRATH=true, FROSTFIRE_BOLT=true,
    FELFIRE=true, ICE_LANCE=true, FROST_BLAST=true, POLYMORPH_COW=true, POLYMORPH_PIG=true, POLYMORPH_TURTLE=true,
    DETECT_MAGIC=true,
}
local function SelectedTarget(key)
    if not UnitExists("target") then return nil end
    if friendlyTarget[key] then
        if type(UnitCanAssist) ~= "function" or not UnitCanAssist("player", "target") then return nil end
        -- A self-buff must never speak an unrelated selected unit's name.
        local name = SafeUnitName("target")
        if type(UnitIsUnit) == "function" then
            if UnitIsUnit("target", "player") then return nil end
        elseif name == SafeUnitName("player") then
            return nil
        end
        return name
    end
    if hostileTarget[key] then
        if type(UnitIsUnit) == "function" and UnitIsUnit("target", "player") then return nil end
        if type(UnitCanAttack) ~= "function" or not UnitCanAttack("player", "target") then
            return nil
        end
        return SafeUnitName("target")
    end
    return nil
end
function addon.BuildText(key)
    local lang = addon.db.outputLanguage
    if not addon.availableLocales[lang] then lang = "deDE" end
    local entries = addon.localeData[lang] and addon.localeData[lang].texts
    local entry = (entries and entries[key]) or (addon.localeData.deDE.texts and addon.localeData.deDE.texts[key])
    local target = SelectedTarget(key)
    local function personalText()
        local personal = addon.GetPersonalText(key, target)
        if personal then return personal end
    end
    local function standardText()
        if type(entry) ~= "table" then return nil end
        local music = addon.ChooseMusicText and addon.ChooseMusicText(key)
        if music then return music end
        local pool = target and entry.ziel or entry.gruppe
        -- Give a known race its own voice on some casts; fall back to spell pool.
        local _, race = UnitRace("player")
        race = addon.NormalizeRace(race)
        local racial = addon.localeData[lang] and addon.localeData[lang].racial
        local racePool = racial and racial[race] and racial[race][key]
        if type(racePool) == "table" and #racePool > 0 and math.random(100) <= (addon.db.racialTextChance or 40) then
            pool = racePool
        end
        if type(pool) ~= "table" or #pool == 0 then pool = entry.gruppe end
        if type(pool) ~= "table" or #pool == 0 then return nil end
        local line = pool[math.random(#pool)]
        if not target and line:find("%s", 1, true) then
            local alternatives = {}
            for _, candidate in ipairs(entry.gruppe or {}) do
                if type(candidate) == "string" and not candidate:find("%s", 1, true) then
                    alternatives[#alternatives + 1] = candidate
                end
            end
            if #alternatives == 0 then return nil end
            line = alternatives[math.random(#alternatives)]
        end
        return line:gsub("%%([%%s])", function(token)
            return token == "%" and "%" or (target or "")
        end)
    end
    return addon.SelectPersonalOrStandard(personalText, standardText)
end
