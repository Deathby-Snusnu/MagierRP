-- SPDX-License-Identifier: MPL-2.0
-- Copyright (c) 2026 Hannes Weichselbaum
--
-- This Source Code Form is subject to the terms of the Mozilla Public
-- License, v. 2.0. If a copy of the MPL was not distributed with this
-- file, You can obtain one at https://mozilla.org/MPL/2.0/.

local _, addon = ...
function addon.AmbientText()
    local function personalText()
        local personal = addon.GetLocalizedPersonalText and addon.GetLocalizedPersonalText("AMBIENT_DEFAULT")
        if personal then return personal end
    end
    local function standardText()
        local lang = addon.db.outputLanguage
        if not addon.availableLocales[lang] then lang = "deDE" end
        local data = addon.localeData[lang].ambient or addon.localeData.deDE.ambient
        local _, race = UnitRace("player")
        race = addon.NormalizeRace(race)
        local pool = data[race] or data.NEUTRAL
        if type(pool) ~= "table" or #pool == 0 then pool = data.NEUTRAL end
        return pool[math.random(#pool)]
    end
    if addon.SelectPersonalOrStandard then
        return addon.SelectPersonalOrStandard(personalText, standardText)
    end
    return personalText() or standardText()
end

-- Timer only mark pending RP; chat is sent by an explicit player RP action.
local pending = false
function addon.QueueAmbient()
    if not addon.ready or not addon.db or not addon.db.ambientEnabled then return false end
    local _, class = UnitClass("player")
    if class ~= "MAGE" then return false end
    if not addon.db.ambientInCombat and UnitAffectingCombat and UnitAffectingCombat("player") then return false end
    if math.random(100) > addon.db.ambientChance then return false end
    pending = true
    return true
end
function addon.HasPendingAmbient()
    return pending
end
function addon.ClearPendingAmbient()
    pending = false
end
function addon.FlushPendingAmbient()
    if not addon.ready or not addon.db or not addon.db.ambientEnabled then
        pending = false
        return false
    end
    if not pending then return false end
    local _, class = UnitClass("player")
    if class ~= "MAGE" or not addon.CooldownReady() or addon.db.textChance <= 0 then return false end
    if not addon.db.ambientInCombat and UnitAffectingCombat and UnitAffectingCombat("player") then return false end
    local line = addon.AmbientText()
    if not line or not addon.SendText(line) then return false end
    pending = false
    addon.StartCooldown()
    return true
end
-- Invalidate old timers and reminders whenever settings change.
local generation = 0
function addon.ResetAmbientTimer()
    pending = false
    generation = generation + 1
    local current = generation
    if not addon.ready or not addon.db or not addon.db.ambientEnabled then return end
    if not C_Timer or type(C_Timer.After) ~= "function" then return end
    local min = math.floor(addon.db.ambientMinInterval or 120)
    local max = math.floor(addon.db.ambientMaxInterval or 300)
    if min < 30 then min = 30 end
    if max < min then max = min end
    local function Schedule()
        local delay = math.random(min, max)
        C_Timer.After(delay, function()
            if current ~= generation or not addon.db.ambientEnabled then return end
            addon.QueueAmbient()
            if current == generation and addon.db.ambientEnabled then Schedule() end
        end)
    end
    Schedule()
end
