-- SPDX-License-Identifier: MPL-2.0
-- Copyright (c) 2026 Hannes Weichselbaum
--
-- This Source Code Form is subject to the terms of the Mozilla Public
-- License, v. 2.0. If a copy of the MPL was not distributed with this
-- file, You can obtain one at https://mozilla.org/MPL/2.0/.

local _, addon = ...
local supported = { SAY=true, YELL=true, PARTY=true, RAID=true, INSTANCE_CHAT=true, AUTO=true }
local function resolveChannel(value)
    if not supported[value] then return nil end
    if value == "AUTO" then
        if IsInGroup and LE_PARTY_CATEGORY_INSTANCE and IsInGroup(LE_PARTY_CATEGORY_INSTANCE) then
            return "INSTANCE_CHAT"
        elseif (IsInRaid and IsInRaid()) or (GetNumRaidMembers and GetNumRaidMembers() > 0) then
            return "RAID"
        elseif (IsInGroup and IsInGroup()) or (GetNumPartyMembers and GetNumPartyMembers() > 0) then
            return "PARTY"
        end
        return "SAY"
    end
    if value == "PARTY" and not ((IsInGroup and IsInGroup()) or (GetNumPartyMembers and GetNumPartyMembers() > 0)) then return nil end
    if value == "RAID" and not ((IsInRaid and IsInRaid()) or (GetNumRaidMembers and GetNumRaidMembers() > 0)) then return nil end
    if value == "INSTANCE_CHAT" and not (IsInGroup and LE_PARTY_CATEGORY_INSTANCE and IsInGroup(LE_PARTY_CATEGORY_INSTANCE)) then return nil end
    return value
end

function addon.SendText(line)
    if type(line) ~= "string" or line == "" then return false end
    local first, last = line:sub(1,1) == "*", line:sub(-1) == "*"
    if first ~= last then return false end
    local emote = first and last
    if emote then line = line:sub(2,-2) end
    line = line:match("^%s*(.-)%s*$")
    if line == "" or #line > 255 or line:find("[\r\n]") or line:find("|", 1, true) then return false end
    local requested = addon.db and addon.db.chatChannel or "SAY"
    local channel = emote and "EMOTE" or resolveChannel(requested)
    if not channel then return false end
    local languageID
    if requested ~= "AUTO" and (channel == "SAY" or channel == "YELL") then
        local rpChat = _G.RPChatMod
        if type(rpChat) == "table" and type(rpChat.GetChatLanguageID) == "function" then
            languageID = rpChat.GetChatLanguageID(channel)
        end
    end
    if C_ChatInfo and type(C_ChatInfo.SendChatMessage) == "function" then
        C_ChatInfo.SendChatMessage(line, channel, languageID)
    elseif type(SendChatMessage) == "function" then
        SendChatMessage(line, channel, languageID)
    else
        return false
    end
    return true
end
