-- SPDX-License-Identifier: MPL-2.0
-- Copyright (c) 2026 Hannes Weichselbaum
--
-- This Source Code Form is subject to the terms of the Mozilla Public
-- License, v. 2.0. If a copy of the MPL was not distributed with this
-- file, You can obtain one at https://mozilla.org/MPL/2.0/.

-- Source-only regression tests; run with Lua 5.1 or 5.4 from the addon folder.
local scriptPath = (arg and arg[0] or "tests/test_addon.lua"):gsub("\\", "/")
local root = scriptPath:match("^(.*)tests/test_addon%.lua$") or "./"

local function equal(actual, expected, label)
    assert(actual == expected, (label or "value") .. ": expected " ..
        tostring(expected) .. ", got " .. tostring(actual))
end

local function contains(value, fragment, label)
    assert(type(value) == "string" and value:find(fragment, 1, true),
        (label or "text") .. ": expected " .. tostring(value) ..
        " to contain " .. tostring(fragment))
end

local function loadInEnvironment(path, environment)
    local chunk, err
    if setfenv then
        chunk, err = loadfile(path)
        assert(chunk, err)
        setfenv(chunk, environment)
    else
        chunk, err = loadfile(path, "t", environment)
        assert(chunk, err)
    end
    return chunk
end

local function newAddon(savedDatabase)
    local state = {
        class = "MAGE",
        race = "GNOME",
        target = "Anduin",
        secretTarget = "SECRET-TARGET-SENTINEL",
        player = "Aegwynn",
        targetIsPlayer = false,
        canAssist = true,
        canAttack = true,
        now = 100,
        roll = 1,
        choice = 1,
        sent = {},
        messages = {},
        frames = {},
        timers = {},
        loaded = {},
    }
    local environment = {
        assert = assert,
        error = error,
        ipairs = ipairs,
        next = next,
        pairs = pairs,
        pcall = pcall,
        select = select,
        setmetatable = setmetatable,
        string = string,
        table = table,
        tonumber = tonumber,
        tostring = tostring,
        type = type,
        math = {},
    }
    for key, value in pairs(math) do
        environment.math[key] = value
    end
    environment.math.random = function(limit, maximum)
        if maximum then return limit end
        if limit == 100 then return state.roll end
        if limit then return math.min(state.choice, limit) end
        return 0.5
    end
    environment._G = environment
    environment.SlashCmdList = {}
    environment.MagierRP_CharacterDB = savedDatabase
    environment.print = function(message)
        state.messages[#state.messages + 1] = tostring(message)
    end
    environment.UnitClass = function() return "Mage", state.class end
    environment.UnitRace = function() return "Gnome", state.race end
    environment.UnitExists = function(unit)
        return unit == "target" and state.target ~= nil
    end
    environment.UnitCanAssist = function(_, unit)
        return unit == "target" and state.canAssist
    end
    environment.UnitCanAttack = function(_, unit)
        return unit == "target" and state.canAttack
    end
    environment.UnitIsUnit = function(a, b)
        return a == "target" and b == "player" and state.targetIsPlayer
    end
    environment.UnitName = function(unit)
        if unit == "player" then return state.player end
        return state.target
    end
    environment.issecretvalue = function(value)
        return value == state.secretTarget
    end
    environment.GetTime = function() return state.now end
    environment.C_Timer = { After = function(delay, callback)
        state.timers[#state.timers + 1] = callback
    end }
    environment.SendChatMessage = function(text, channel)
        state.sent[#state.sent + 1] = { text = text, channel = channel }
    end
    environment.CreateFrame = function()
        local frame = { events = {}, scripts = {} }
        function frame:RegisterEvent(event) self.events[event] = true end
        function frame:SetScript(event, callback) self.scripts[event] = callback end
        state.frames[#state.frames + 1] = frame
        return frame
    end

    local namespace = {}
    local toc = assert(io.open(root .. "MagierRP.toc", "r"))
    for line in toc:lines() do
        line = line:match("^%s*(.-)%s*$")
        if line ~= "" and line:sub(1, 1) ~= "#" then
            local path = line:gsub("\\", "/")
            state.loaded[#state.loaded + 1] = path
            loadInEnvironment(root .. path, environment)("MagierRP", namespace)
        end
    end
    toc:close()

    function state.login()
        for _, frame in ipairs(state.frames) do
            if frame.events.PLAYER_LOGIN then
                frame.scripts.OnEvent(frame, "PLAYER_LOGIN")
            end
        end
    end
    function state.command(message)
        environment.SlashCmdList.MAGIERRP(message)
    end
    return environment, namespace, state
end

local tests = {}
local function test(name, callback)
    tests[#tests + 1] = { name = name, callback = callback }
end

test("command validation messages use warning and error colors", function()
    local _, app, state = newAddon()
    state.login()
    for _, command in ipairs({
        "chance 101", "cooldown 3601", "racial 101", "language invalid",
        "channel invalid", "list invalid", "ambient chance 101",
        "ambient interval 29 30", "ambient invalid", "music chance 101", "music invalid",
    }) do
        local count = #state.messages
        state.command(command)
        equal(#state.messages, count + 1, command)
        local message = state.messages[#state.messages]
        local prefix = "|cff69CCF0MagierRP:|r |cffFFD166Benutzung:"
        equal(message:sub(1, #prefix), prefix, command)
        equal(message:sub(-2), "|r", command)
    end
    state.command("unknown-command")
    equal(state.messages[#state.messages],
        "|cff69CCF0MagierRP:|r |cffFF6060Unbekannter Befehl/Zauberschluessel: UNKNOWN-COMMAND. /mrp help|r")
    state.command("chance 50")
    equal(app.db.textChance, 50)
    equal(state.messages[#state.messages], "|cff69CCF0MagierRP:|r Textchance: 50")
    equal(#state.sent, 0)
end)

test("TOC loads the private addon and login initializes saved variables", function()
    local env, app, state = newAddon()
    equal(state.loaded[1], "config/Settings.lua")
    equal(state.loaded[#state.loaded], "MagierRP.lua")
    equal(env.MagierRP, app)
    equal(app.ready, false)
    equal(app.TryText("FIREBALL"), false)
    state.login()
    equal(app.ready, true)
    equal(env.MagierRP_CharacterDB.textChance, 100)
    equal(env.MagierRP_CharacterDB.cooldown, 0)
    equal(env.MagierRP_CharacterDB.outputLanguage, "deDE")
    equal(env.MagierRP_CharacterDB.racialTextChance, 40)
end)

test("saved settings are preserved and invalid racial chance is clamped", function()
    local db = {
        textChance = 35,
        cooldown = 7,
        outputLanguage = "frFR",
        racialTextChance = 150,
        custom = "preserved",
    }
    local env, _, state = newAddon(db)
    state.login()
    equal(env.MagierRP_CharacterDB, db)
    equal(db.textChance, 35)
    equal(db.cooldown, 7)
    equal(db.outputLanguage, "frFR")
    equal(db.racialTextChance, 100)
    equal(db.custom, "preserved")
end)

test("localized text resolves targets and falls back for unavailable languages", function()
    local _, app, state = newAddon()
    state.login()
    app.db.racialTextChance = 0
    app.db.outputLanguage = "enUS"
    contains(app.BuildText("FIREBALL"), "Anduin", "English target text")
    app.db.outputLanguage = "missing"
    contains(app.BuildText("FIREBALL"), "Anduin", "German fallback target text")
    state.canAssist = false
    assert(not app.BuildText("ARCANE_INTELLECT"):find("Anduin", 1, true), "self buff leaked selected enemy")
    assert(not app.BuildText("ARCANE_INTELLECT"):find("Aegwynn", 1, true), "self buff named caster")
    state.canAssist = true
    contains(app.BuildText("ARCANE_INTELLECT"), "Anduin", "real friendly target")
end)

test("secret target names never leak and use localized non-target text", function()
    local _, app, state = newAddon()
    state.login()
    app.db.racialTextChance = 0
    state.target = state.secretTarget
    local locales = {
        { language = "deDE" },
        { language = "enUS" },
        { language = "frFR" },
    }
    for _, locale in ipairs(locales) do
        app.db.outputLanguage = locale.language
        for _, key in ipairs({ "ARCANE_INTELLECT", "FIREBALL" }) do
            local entry = app.localeData[locale.language].texts[key]
            local expected = entry.gruppe[1]
            local text = app.BuildText(key)
            equal(text, expected, locale.language .. " " .. key .. " secret target")
            assert(not text:find(state.secretTarget, 1, true), "secret target name leaked")
        end
    end
end)

test("target names remain usable without the secret-value API", function()
    local env, app, state = newAddon()
    state.login()
    app.db.racialTextChance = 0
    env.issecretvalue = nil
    contains(app.BuildText("FIREBALL"), "Anduin", "target text without secret API")
end)

test("friendly target identity takes precedence over matching names", function()
    local env, app, state = newAddon()
    state.login()
    app.db.racialTextChance = 0
    state.target = state.player
    contains(app.BuildText("ARCANE_INTELLECT"), state.player, "same-name friendly target")
    state.targetIsPlayer = true
    assert(not app.BuildText("ARCANE_INTELLECT"):find(state.player, 1, true),
        "self target named caster")
    state.targetIsPlayer = false
    env.UnitIsUnit = nil
    assert(not app.BuildText("ARCANE_INTELLECT"):find(state.player, 1, true),
        "name fallback recognized player")
end)

test("self, armor, conjure and area spells do not mention a selected opponent", function()
    local _, app, state = newAddon()
    state.login()
    app.db.racialTextChance = 0
    state.canAssist = false
    state.canAttack = true
    local untargeted = {
        "ICE_BARRIER", "ICE_BLOCK", "FROST_ARMOR", "ICE_ARMOR", "MAGE_ARMOR",
        "FIRE_WARD", "FROST_WARD", "MANA_SHIELD", "ARCANE_POWER",
        "ARCANE_BRILLIANCE", "EVOCATION", "BLINK", "COLD_SNAP",
        "CONJURE_FOOD", "CONJURE_WATER", "CREATE_MANA_GEM",
        "CONJURE_MANA_RUBY", "PORTAL_STORMWIND", "TELEPORT_IRONFORGE",
        "FROST_NOVA", "BLIZZARD", "FLAMESTRIKE",
    }
    for _, key in ipairs(untargeted) do
        local line = app.BuildText(key)
        assert(type(line) == "string", "missing " .. key)
        assert(not line:find("Anduin", 1, true), key .. " leaked selected target")
        assert(not line:find("Aegwynn", 1, true), key .. " named caster")
    end
    state.canAttack = false
    local line = app.BuildText("ICE_LANCE")
    assert(not line:find("Anduin", 1, true), "hostile-only spell used friendly selection")
end)

test("racial spell pools are selected at the configured chance", function()
    local _, app, state = newAddon()
    state.login()
    app.db.outputLanguage = "deDE"
    app.db.racialTextChance = 100
    state.race = "GNOME"
    equal(app.BuildText("FIREBALL"), app.localeData.deDE.racial.GNOME.FIREBALL[1])
end)

test("slash aliases, class restriction, chance, and cooldown are enforced", function()
    local env, app, state = newAddon()
    equal(env.SLASH_MAGIERRP1, "/mrp")
    equal(env.SLASH_MAGIERRP2, "/magierrp")
    equal(app.TryText("FIREBALL"), false)
    state.login()
    state.command("list")
    contains(table.concat(state.messages, "\n"), "Zauberschluessel")
    app.db.textChance = 0
    equal(app.TryText("FIREBALL"), false)
    equal(#state.sent, 0)
    app.db.textChance = 100
    app.db.cooldown = 10
    equal(app.TryText("FIREBALL"), true)
    equal(app.TryText("FIREBALL"), false)
    state.now = 110
    equal(app.TryText("FIREBALL"), true)
    state.class = "PRIEST"
    equal(app.TryText("FIREBALL"), false)
    -- Ignored classes must not emit warning spam.
    equal(app.TryText("FIREBALL"), false)
end)

test("manual ambient and emotes use the intended chat channels", function()
    local _, app, state = newAddon()
    state.login()
    app.db.textChance = 100
    app.db.cooldown = 0
    state.command("ambient")
    equal(state.sent[1].channel, "SAY")
    app.BuildText = function() return "*hebt die Hand.*" end
    equal(app.TryText("FIREBALL"), true)
    equal(state.sent[2].channel, "EMOTE")
    equal(state.sent[2].text, "hebt die Hand.")
end)

test("MusicRP 0.1.3 remains optional and works in all locales", function()
    local env, app, state = newAddon()
    state.login()
    equal(app.db.musicEnabled, false)
    equal(app.db.musicChance, 15)
    for _, language in ipairs({"deDE","enUS","frFR"}) do
        app.db.outputLanguage=language
        for key, reference in pairs(app.musicRPReferences) do
            local pool=app.musicRP[language][key]
            assert(type(reference.artist)=="string" and type(reference.song)=="string")
            assert(type(pool)=="table" and (#pool==2 or #pool==4))
            for index, text in ipairs(pool) do
                assert(type(text)=="string")
                if index % 2 == 0 then
                    assert(text:sub(1,1)=="*" and text:sub(-1)=="*")
                else
                    assert(text:sub(1,1)~="*" and text:sub(-1)~="*")
                end
                assert(#text<=255)
            end
        end
    end
    state.command("music on")
    state.command("music chance 100")
    equal(app.db.musicEnabled, true)
    equal(app.db.musicChance, 100)
    for _, language in ipairs({"deDE", "enUS", "frFR"}) do
        app.db.outputLanguage = language
        for choice = 1, 2 do
            state.choice = choice
            equal(app.TryText("FIREBALL"), true)
            local expected = app.musicRP[language].FIREBALL[choice]
            local sent = state.sent[#state.sent]
            equal(sent.channel, choice == 2 and "EMOTE" or "SAY")
            equal(sent.text, choice == 2 and expected:sub(2, -2) or expected)
        end
        for _, key in ipairs({"ARCANE_BLAST", "POLYMORPH"}) do
            for choice = 3, 4 do
                state.choice = choice
                equal(app.TryText(key), true)
                local expected = app.musicRP[language][key][choice]
                local sent = state.sent[#state.sent]
                equal(sent.channel, choice == 4 and "EMOTE" or "SAY")
                equal(sent.text, choice == 4 and expected:sub(2, -2) or expected)
            end
        end
    end
    state.command("music chance 101")
    equal(app.db.musicChance,100)
    state.command("music off")
    equal(app.ChooseMusicText("FIREBALL"),nil)
end)

test("MusicRP repairs invalid saved settings", function()
    local _, app, state = newAddon({musicEnabled="yes", musicChance=140})
    state.login()
    equal(app.db.musicEnabled,false)
    equal(app.db.musicChance,15)
end)

test("ambient timer never sends; explicit RP flushes one pending line", function()
    local _, app, state = newAddon({ambientEnabled=true, ambientChance=100, textChance=100, cooldown=0})
    state.login()
    equal(#state.timers, 1)
    state.timers[1]()
    equal(#state.sent, 0)
    app.AmbientText = function() return "Ambient sentinel" end
    app.BuildText = function() return "Spell sentinel" end
    equal(app.TryText("FIREBALL"), true)
    equal(state.sent[1].text, "Ambient sentinel")
    equal(app.TryText("FIREBALL"), true)
    equal(state.sent[2].text, "Spell sentinel")
    state.timers[2]()
    app.db.ambientEnabled = false
    app.ResetAmbientTimer()
    state.timers[3]()
    equal(#state.sent, 2)
    app.db.ambientEnabled = true
    app.ResetAmbientTimer()
    equal(app.TryText("FIREBALL"), true)
    equal(state.sent[3].text, "Spell sentinel")
end)

test("preferred modern chat API, input validation and no fallback on invalid channel", function()
    local env, app, state = newAddon()
    state.login()
    local modern = {}
    env.C_ChatInfo = { SendChatMessage = function(text, channel) modern[#modern+1] = {text, channel} end }
    equal(app.SendText("* test *"), true)
    equal(modern[1][1], "test")
    equal(modern[1][2], "EMOTE")
    equal(#state.sent, 0)
    for _, bad in ipairs({"*", "**", "*broken", "a|b", "a\nb", string.rep("x", 256)}) do
        equal(app.SendText(bad), false)
    end
    app.db.chatChannel = "PARTY"
    equal(app.SendText("test"), false)
    equal(#modern, 1)
    env.C_ChatInfo = nil
    env.SendChatMessage = nil
    app.db.chatChannel = "SAY"
    equal(app.SendText("test"), false)
end)

test("ambient commands configure, cancel and restart without timer chat", function()
    local env, app, state = newAddon()
    state.login()
    equal(app.db.ambientEnabled, false)
    state.command("ambient chance 100")
    state.command("ambient interval 30 7200")
    equal(app.db.ambientMinInterval, 30)
    equal(app.db.ambientMaxInterval, 7200)
    state.command("ambient interval 29 30")
    state.command("ambient interval 40 30")
    state.command("ambient interval 30 7201")
    state.command("ambient chance 101")
    equal(app.db.ambientMinInterval, 30)
    equal(app.db.ambientMaxInterval, 7200)
    equal(app.db.ambientChance, 100)
    state.command("ambient on")
    equal(#state.timers, 1)
    state.timers[1]()
    equal(app.HasPendingAmbient(), true)
    equal(#state.sent, 0)
    state.command("ambient status")
    contains(table.concat(state.messages, "\n"), "Vorgemerkt ja")
    state.command("ambient off")
    equal(app.HasPendingAmbient(), false)
    state.timers[2]()
    equal(#state.sent, 0)
    equal(app.FlushPendingAmbient(), false)
    state.command("ambient on")
    equal(app.HasPendingAmbient(), false)
    state.timers[3]()
    equal(app.HasPendingAmbient(), true)
    app.db.ambientEnabled = false
    equal(app.FlushPendingAmbient(), false)
    equal(app.HasPendingAmbient(), false)
    equal(#state.sent, 0)
    state.command("ambient combat ON")
    equal(app.db.ambientInCombat, true)
    state.command("ambient combat off")
    equal(app.db.ambientInCombat, false)
    state.command("ambient test")
    equal(#state.sent, 1)
    equal(app.db.ambientEnabled, false)
    state.command("lang fr")
    equal(app.db.outputLanguage, "frFR")
end)

test("personal pools preserve settings and override music safely", function()
    local personal = { FIREBALL = {ziel={"Treffer %s, 100%%!"}, gruppe={"Feuer bereit"}},
        ICE_BLOCK={"*friert ein.*"}, PRIVATE_NOTE={"Eigene Szene"} }
    local env, app, state = newAddon({personalTexts=personal, musicEnabled=true, musicChance=100})
    state.login()
    equal(app.db.personalTexts, personal)
    state.target = "Ziel%1"
    for _, lang in ipairs({"deDE","enUS","frFR"}) do
        app.db.outputLanguage = lang
        equal(app.BuildText("FIREBALL"), "Treffer Ziel%1, 100%!")
    end
    state.target = state.secretTarget
    equal(app.BuildText("FIREBALL"), "Feuer bereit")
    state.target = "Anduin"
    state.canAttack = false
    equal(app.BuildText("FIREBALL"), "Feuer bereit")
    state.canAttack = true
    app.db.personalTexts.ICE_BLOCK = {"%s", "*friert ein.*"}
    equal(app.BuildText("ICE_BLOCK"), "*friert ein.*")
    state.command("ICE_BLOCK")
    equal(state.sent[#state.sent].channel, "EMOTE")
    state.command("list")
    contains(table.concat(state.messages,"\n"),"PRIVATE_NOTE")
    state.command("PRIVATE_NOTE")
    equal(state.sent[#state.sent].text,"Eigene Szene")
    app.db.personalTexts.FIREBALL = {false, "", "*", "*broken", "a|b", "a\nb", string.rep("x",256), "%p"}
    equal(app.BuildText("FIREBALL"), app.ChooseMusicText("FIREBALL"))
    app.db.personalTexts.FIREBALL = {"%s"}
    state.target = string.rep("x",256)
    equal(app.BuildText("FIREBALL"), app.ChooseMusicText("FIREBALL"))
    app.db.personalTexts = "invalid"
    app.InitializeDatabase()
    equal(type(app.db.personalTexts),"table")
    local _, other, second = newAddon()
    second.login()
    equal(other.db.personalTexts.PRIVATE_NOTE,nil)
end)

test("AUTO uses central language for solo SAY but never for group chat", function()
    local env, app, state = newAddon()
    state.login()
    local calls = {}
    local language = 13
    env.RPChatMod = {GetChatLanguageID=function(channel)
        calls[#calls+1] = channel
        return language
    end}
    local sent = {}
    env.C_ChatInfo = {SendChatMessage=function(line, channel, id)
        sent[#sent+1] = {line, channel, id}
    end}
    local group = false
    env.IsInGroup = function() return group end
    app.db.chatChannel = "AUTO"
    equal(app.SendText("Solo"), true)
    equal(sent[1][2], "SAY")
    equal(sent[1][3], 13)
    equal(calls[1], "SAY")
    language = nil
    equal(app.SendText("Standard"), true)
    equal(sent[2][3], nil)
    group = true
    equal(app.SendText("Gruppe"), true)
    equal(sent[3][2], "PARTY")
    equal(sent[3][3], nil)
    equal(#calls, 2)
    equal(app.SendText("*winkt.*"), true)
    equal(sent[4][2], "EMOTE")
    equal(sent[4][3], nil)
    equal(#calls, 2)
end)

test("specific polymorph variants have safe target and racial pools in every locale", function()
    local _, app, state = newAddon({textChance=100, cooldown=0, racialTextChance=0, musicEnabled=false})
    state.login()
    for _, lang in ipairs({"deDE","enUS","frFR"}) do
        app.db.outputLanguage = lang
        local data = app.localeData[lang]
        for _, key in ipairs({"POLYMORPH_PIG","POLYMORPH_TURTLE","POLYMORPH_COW"}) do
            state.target = "Anduin"
            state.canAttack = true
            state.canAssist = false
            state.choice = 1
            if key ~= "POLYMORPH_COW" or lang ~= "deDE" then
                contains(app.BuildText(key), "Anduin")
            end
            state.canAttack = false
            local line = app.BuildText(key)
            assert(line and not line:find("Anduin",1,true) and not line:find("%s",1,true))
            state.target = state.secretTarget
            state.canAttack = true
            line = app.BuildText(key)
            assert(line and not line:find(state.secretTarget,1,true))
            state.target = nil
            app.db.racialTextChance=100
            for race, pools in pairs(data.racial) do
                state.race = race
                if key ~= "POLYMORPH_COW" then equal(#pools[key],3) end
                for index=1,#pools[key] do
                    state.choice=index
                    equal(app.BuildText(key),pools[key][index])
                end
            end
            app.db.racialTextChance=0
        end
    end
end)

for _, item in ipairs(tests) do
    local ok, err = pcall(item.callback)
    if not ok then
        io.stderr:write("FAIL: " .. item.name .. "\n" .. tostring(err) .. "\n")
        os.exit(1)
    end
end

print("MagierRP: " .. #tests .. " source-only tests passed")
