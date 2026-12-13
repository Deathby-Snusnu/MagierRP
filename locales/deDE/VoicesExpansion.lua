-- SPDX-License-Identifier: CC-BY-SA-4.0
-- Additive, original mage spell and ambient voices; no event handlers.
local _, addon = ...
local root = addon.localeData.deDE
local function add(existing, texts)
    if type(existing) ~= "table" then return end
    for _, line in ipairs(texts) do
        local found = false
        for _, old in ipairs(existing) do if old == line then found = true; break end end
        if not found then existing[#existing + 1] = line end
    end
end
add(root.texts.ARCANE_BLAST.gruppe, { "Die Gleichung ist stabil. Nur der Raum daneben nicht.", "*zieht vier leuchtende Linien zusammen, bis die Luft unter ihrer Spannung knistert.*" })
add(root.texts.ICE_LANCE.gruppe, { "Ein sauberer Eiskristall braucht weder Drohung noch Erklärung.", "*dreht die Hand und schleudert eine schmale, funkelnde Frostspitze fort.*" })
add(root.texts.POLYMORPH.gruppe, { "Die Verwandlung ist vorübergehend. Der Spott vermutlich nicht.", "*zeichnet einen winzigen Kreis in die Luft und hebt prüfend eine Augenbraue.*" })
add(root.texts.PORTAL.gruppe, { "Bitte nur einzeln durch das Portal. Die letzte Gruppe endete im Bücherregal.", "*prüft den Rand des schimmernden Durchgangs mit einem vorsichtigen Finger.*" })
add(root.texts.FIREBALL.gruppe, { "Die Brennkurve ist wunderschön. Die Sicherheitsabstände leider nicht.", "*bläst auf eine glimmende Rune, die augenblicklich zu einer Feuerkugel wächst.*" })
add(root.ambient.GNOME, { "Meine Versuchsanordnung ist sicher. Ich habe sie zweimal gefragt.", "*schiebt eine rauchende Spule unauffällig hinter den Zauberhut.*" })
add(root.ambient.HUMAN, { "Ein kluger Magier kennt nicht nur seine Macht, sondern auch ihre Grenzen.", "*ordnet die Formeln sorgfältig nach Schwierigkeit und Risiko.*" })
add(root.ambient.BLOODELF, { "Selbst eine kleine Rune verdient eine makellose Ausführung.", "*richtet einen Kristall aus, bis sein Licht genau in der Mitte ruht.*" })

-- Distinct travel, study and transformation voices. Target modes unchanged.
local travelAndStudy = {
    TELEPORT_STORMWIND = {"Der Duft von Brot und die Geräusche der Altstadt. Ich kann die Koordinaten beinahe hören.", "*faltet eine leuchtende Skizze der weißen Türme zu einem einzigen Punkt.*"},
    PORTAL_STORMWIND = {"Sturmwind. Bitte den Wachleuten erklären, dass wir nicht vom Himmel gefallen sind.", "*lässt die Silhouette der Stadttore im Durchgang Gestalt annehmen.*"},
    TELEPORT_IRONFORGE = {"Warmer Stein, kalte Bergluft. Die Temperaturdifferenz ist einkalkuliert.", "*zieht den Umriss einer Berghalle in eine glühende Zielrune.*"},
    PORTAL_IRONFORGE = {"Eisenschmiede. Wer mit einem leeren Krug zurückkehrt, hat die Reise falsch geplant.", "*öffnet einen Lichtbogen, in dessen Tiefe warmer Fels schimmert.*"},
    TELEPORT_DARNASSUS = {"Heute tausche ich die staubige Straße gegen das Rauschen der Blätter.", "*fängt einen silbrigen Blattumriss in der Teleportrune ein.*"},
    PORTAL_DARNASSUS = {"Darnassus. Bitte auf der anderen Seite etwas leiser auftreten.", "*lässt einen grünen Lichtschimmer zwischen den Portalrunen aufsteigen.*"},
    TELEPORT_DALARAN = {"Es gibt dort Bücher, die noch nichts von meiner neuesten Theorie wissen.", "*zieht eine violette Turmsilhouette zu einem leuchtenden Zielpunkt zusammen.*"},
    PORTAL_DALARAN = {"Dalaran. Die eigentliche Gefahr beginnt in der Bibliothek, kurz vor Ladenschluss.", "*ordnet die schwebenden Portalzeichen wie Buchseiten vor einer violetten Schwelle.*"},
    TELEPORT_ORGRIMMAR = {"Rote Mauern und trockener Wind. Wenigstens muss ich keinen Staubzauber erfinden.", "*sammelt einen rötlichen Schimmer im Zentrum der Zielglyphe.*"},
    PORTAL_ORGRIMMAR = {"Der Weg zur Stadt der Horde ist offen. Die Geste des Friedens bitte nicht vergessen.", "*weitet den Durchgang, bis sich rote Mauern im Licht abzeichnen.*"},
    TELEPORT_UNDERCITY = {"Die horizontale Koordinate stimmt. Die vertikale ist diesmal besonders wichtig.", "*prüft die Tiefenmarkierung einer grünlich leuchtenden Zielrune.*"},
    PORTAL_UNDERCITY = {"Unterstadt. Die Reise ist kurz, der Geruch möglicherweise nachhaltiger.", "*hält die Hand am grünlich schimmernden Portalrand und kontrolliert die Schwelle.*"},
    TELEPORT_THUNDER_BLUFF = {"Der Zielpunkt liegt hoch. Ich berechne lieber noch einmal die Höhe.", "*hebt eine schwebende Zielmarke über das Bild einer weiten Ebene.*"},
    PORTAL_THUNDER_BLUFF = {"Donnerfels. Bitte nicht aus Gewohnheit vom Ausgang in den nächsten Abgrund treten.", "*richtet den Durchgang auf eine im Licht sichtbare hölzerne Plattform aus.*"},
    POLYMORPH_COW = {"Ein erstaunlicher Zuwachs an Wiederkäuerkompetenz.", "*vergleicht die neuen Hornumrisse mit einer Skizze im Zauberbuch.*"},
    ARCANE_RESEARCH = {"Wenn die Theorie recht behält, werde ich berühmt. Andernfalls habe ich einen interessanten Bericht.", "*notiert neben einer flimmernden Gleichung ein großes Fragezeichen.*"},
    LEYLINE_SENSE = {"Da unten fließt etwas, das noch nie einen Straßenplan gesehen hat.", "*hält einen Kristall über zwei sich kreuzende Lichtlinien und lauscht.*"},
    WAND_MAINTENANCE = {"Ein lockerer Zauberstab ist der kürzeste Weg zu einem ungewollten Experiment.", "*poliert den Zauberstab und betrachtet die Fassung im Licht.*"},
    PORTAL_ETIQUETTE = {"Vor dem Betreten bitte die Zielstadt prüfen. Beschwerden nimmt die Raumzeit nicht entgegen.", "*hält eine kleine Karte mit zwei beschrifteten Portalrändern hoch.*"},
    REAGENT_PREPARATION = {"Wenn zwei Phiolen gleich aussehen, ist das kein Beweis für identischen Inhalt.", "*ordnet beschriftete Reagenzien in getrennte Fächer der Tasche.*"},
    SPELLBOOK_STUDY = {"Das Buch behauptet, die Formel sei einfach. Das Buch hat gut reden.", "*markiert einen widersprüchlichen Absatz und legt einen zweiten Folianten daneben.*"},
}
for key, lines in pairs(travelAndStudy) do
    local entry = assert(root.texts[key],key)
    add(entry.gruppe,lines)
    if entry.ziel and #entry.ziel>0 then add(entry.ziel,lines) end
end
local ambientVoices = {
    GNOME = {"Meine Versuchsanordnung wurde heute nicht evakuiert. Ein persönlicher Rekord.", "*zählt die unbeschädigten Knöpfe am Messgerät und lächelt zufrieden.*"},
    HUMAN = {"Die wichtigste Frage einer Vorlesung ist oft jene, die erst nach dem Ende gestellt wird.", "*legt eine lose Notiz zwischen zwei Seiten des Lehrbuchs.*"},
    HIGH_ELF = {"Eine uralte Formel kann auch heute noch eine neue Frage stellen.", "*folgt der verblassten Tinte eines alten Randkommentars mit dem Blick.*"},
    BLOODELF = {"Das schönste Siegel ist wertlos, wenn niemand versteht, was es tut.", "*richtet zwei unsymmetrische Kristalle aus und betrachtet die Zwischenräume.*"},
    NIGHTELF = {"Wissen allein schützt nicht vor alten Fehlern. Dazu braucht es Erinnerung.", "*löscht ein Lichtzeichen behutsam, bevor es die Dunkelheit des Hains stört.*"},
    UNDEAD = {"Meine akademische Laufbahn hat die biologische leider überholt.", "*entstaubt einen Folianten und betrachtet den Staub auf den knochigen Fingern.*"},
    TROLL = {"Eine Rune ohne Geschichte ist nur eine hübsche Kratzspur.", "*dreht einen Talisman und summt einen eigenen Rhythmus.*"},
    ORC = {"Stärke im Geist erkennt man auch daran, wann jemand einen Zauber nicht wirkt.", "*schließt das Zauberbuch und betrachtet schweigend die Umgebung.*"},
    DRAENEI = {"Die Sterne wechseln ihren Platz. Unsere Verantwortung bleibt.", "*dreht einen Kristall langsam, bis sich zwei Lichtpunkte begegnen.*"},
    DWARF = {"Ich hab die Formel dreimal geprüft. Das Bier nur einmal, aber das war ein größerer Schluck.", "*wischt einen Bierfleck vom Rand einer Runenskizze.*"},
    NEUTRAL = {"Es ist leichter, eine Formel zu ändern, als sich einzugestehen, dass man sie nicht versteht.", "*lässt einen Lichtpunkt über einer leeren Seite schweben und denkt nach.*"},
}
for race, lines in pairs(ambientVoices) do add(assert(root.ambient[race],race),lines) end
