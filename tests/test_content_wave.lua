-- SPDX-License-Identifier: MPL-2.0
local addon = {}
for line in io.lines("MagierRP.toc") do
    local path = line:gsub("\\","/")
    if path:match("^locales/.*%.lua$") then
        assert(loadfile(path))("MagierRP",addon)
    end
end
local keys={"FIRE_BLAST","ICE_BLOCK","ARCANE_BLAST","POLYMORPH","BLINK","PORTAL"}
local destinations={"STORMWIND","IRONFORGE","DARNASSUS","DALARAN","ORGRIMMAR","UNDERCITY","THUNDER_BLUFF"}
local function count(t) local n=0 for _ in pairs(t) do n=n+1 end return n end
local function check(line)
    assert(type(line)=="string" and #line>0 and #line<=255 and not line:find("[%c|]"),line)
    assert((line:sub(1,1)=="*")==(line:sub(-1)=="*"),line)
    assert(not line:find("%s",1,true),line)
    assert(not line:gsub("%%%%",""):find("%%"),line)
end
for _,lang in ipairs({"deDE","enUS","frFR"}) do
    local d=addon.localeData[lang]
    assert(count(d.texts)==75 and count(d.racial)==10 and count(d.ambient)==11)
    local seen={}
    for race,p in pairs(d.racial) do
        assert(count(p)==69,race)
        for _,key in ipairs(keys) do
            local pool=p[key]
            assert(#pool==3,race.."/"..key)
            for _,line in ipairs(pool) do
                check(line)
                assert(not seen[line],race.."/"..key.." duplicates "..tostring(seen[line]))
                seen[line]=race.."/"..key
            end
            assert(pool[3]:sub(1,1)=="*",key)
        end
    end
    for _,city in ipairs(destinations) do
        for _,prefix in ipairs({"TELEPORT_","PORTAL_"}) do
            local entry=d.texts[prefix..city]
            assert(#entry.ziel==0,prefix..city)
            assert(#entry.gruppe>=(lang=="deDE" and 7 or 6),prefix..city)
            check(entry.gruppe[#entry.gruppe])
            check(entry.gruppe[#entry.gruppe-1])
        end
    end
    for _,pool in pairs(d.ambient) do
        assert(#pool>=7)
        check(pool[#pool]);check(pool[#pool-1])
    end
end
print("MagierRP: full key coverage, 60 distinct racial pools and travel/ambient checks per locale")
