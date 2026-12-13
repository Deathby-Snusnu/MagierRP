-- SPDX-License-Identifier: CC-BY-SA-4.0
-- Additive, original mage spell and ambient voices; no event handlers.
local _, addon = ...
local root = addon.localeData.frFR
local function add(existing, texts)
    if type(existing) ~= "table" then return end
    for _, line in ipairs(texts) do
        local found = false
        for _, old in ipairs(existing) do if old == line then found = true; break end end
        if not found then existing[#existing + 1] = line end
    end
end
add(root.texts.ARCANE_BLAST.gruppe, { "L'équation tient bon. L'espace autour, peut-être pas.", "*réunit quatre traits lumineux jusqu'à faire crépiter l'air sous la tension.*" })
add(root.texts.ICE_LANCE.gruppe, { "Un cristal de glace parfait n'a besoin ni de menace ni d'explication.", "*tourne le poignet et projette une fine lance de givre scintillante.*" })
add(root.texts.POLYMORPH.gruppe, { "La transformation est provisoire. Les moqueries le seront moins.", "*trace un petit cercle dans l'air et arque un sourcil interrogateur.*" })
add(root.texts.PORTAL.gruppe, { "Une personne à la fois dans le portail. Le dernier groupe a fini dans une bibliothèque.", "*teste du doigt le bord du passage scintillant avec prudence.*" })
add(root.texts.FIREBALL.gruppe, { "La courbe de combustion est superbe. La marge de sécurité, moins.", "*souffle sur une rune rougeoyante qui grossit en boule de feu.*" })
add(root.ambient.GNOME, { "Mon expérience est parfaitement sûre. Je lui ai posé la question deux fois.", "*cache discrètement une bobine fumante derrière son chapeau.*" })
add(root.ambient.HUMAN, { "Un mage avisé connaît son pouvoir et ses limites.", "*classe ses formules par difficulté et par risque.*" })
add(root.ambient.BLOODELF, { "Même la plus petite rune mérite une exécution parfaite.", "*aligne un cristal jusqu'à centrer exactement sa lumière.*" })

-- Distinct travel, study and transformation voices. Target modes unchanged.
local travelAndStudy = {
    TELEPORT_STORMWIND = {"L'odeur du pain et les bruits de la vieille ville. J'entends presque les coordonnées.", "*replie un croquis lumineux des tours blanches en un seul point.*"},
    PORTAL_STORMWIND = {"Hurlevent. Expliquez aux gardes que nous ne sommes pas tombés du ciel.", "*laisse la silhouette des portes de la ville se former dans le passage.*"},
    TELEPORT_IRONFORGE = {"Pierre chaude, air froid des montagnes. L'écart de température est prévu.", "*attire le contour d'une salle souterraine dans une rune rougeoyante.*"},
    PORTAL_IRONFORGE = {"Forgefer. Revenir avec une chope vide serait une erreur de planification.", "*ouvre un arc lumineux où scintille la pierre chaude.*"},
    TELEPORT_DARNASSUS = {"Aujourd'hui j'échange la route poussiéreuse contre le bruissement des feuilles.", "*capture un contour de feuille argentée dans la rune de transfert.*"},
    PORTAL_DARNASSUS = {"Darnassus. Veuillez marcher un peu plus doucement de l'autre côté.", "*fait monter une lueur verte entre les runes du portail.*"},
    TELEPORT_DALARAN = {"Il y a là-bas des livres qui ignorent encore ma dernière théorie.", "*resserre une silhouette de tour violette en un point lumineux.*"},
    PORTAL_DALARAN = {"Dalaran. Le vrai danger commence à la bibliothèque, juste avant la fermeture.", "*ordonne les signes flottants comme des pages devant un seuil violet.*"},
    TELEPORT_ORGRIMMAR = {"Murs rouges et vent sec. Au moins, nul besoin d'inventer un sort de poussière.", "*rassemble une lueur rougeâtre au centre du glyphe d'arrivée.*"},
    PORTAL_ORGRIMMAR = {"La route vers la cité de la Horde est ouverte. N'oubliez pas le geste de paix.", "*élargit le passage jusqu'à voir des murs rouges se dessiner.*"},
    TELEPORT_UNDERCITY = {"La coordonnée horizontale est exacte. La verticale importe particulièrement cette fois.", "*vérifie le repère de profondeur d'une rune verdâtre.*"},
    PORTAL_UNDERCITY = {"Fossoyeuse. Le trajet est court ; l'odeur pourrait durer davantage.", "*tient une main près du bord verdâtre et vérifie le seuil.*"},
    TELEPORT_THUNDER_BLUFF = {"La destination est haute. Je préfère recalculer l'altitude.", "*élève un repère flottant au-dessus de l'image d'une vaste plaine.*"},
    PORTAL_THUNDER_BLUFF = {"Les Pitons-du-Tonnerre. Par habitude, ne passez pas de la sortie au ravin suivant.", "*aligne le passage sur une plateforme de bois visible dans la lumière.*"},
    POLYMORPH_COW = {"Une remarquable progression des compétences de ruminant.", "*compare le contour des nouvelles cornes à un croquis du grimoire.*"},
    ARCANE_RESEARCH = {"Si la théorie tient, je serai célèbre. Sinon, j'aurai un rapport intéressant.", "*note un grand point d'interrogation près d'une équation scintillante.*"},
    LEYLINE_SENSE = {"Quelque chose circule là-dessous sans avoir jamais vu de plan de rue.", "*tient un cristal au-dessus de deux lignes lumineuses croisées et écoute.*"},
    WAND_MAINTENANCE = {"Une baguette mal fixée mène droit à une expérience involontaire.", "*polit la baguette et examine sa monture à la lumière.*"},
    PORTAL_ETIQUETTE = {"Vérifiez la destination avant d'entrer. L'espace-temps ne reçoit pas les réclamations.", "*présente une petite carte avec deux bords de portail étiquetés.*"},
    REAGENT_PREPARATION = {"Deux fioles semblables ne prouvent pas que leur contenu soit identique.", "*range les réactifs étiquetés dans des compartiments distincts.*"},
    SPELLBOOK_STUDY = {"Le livre prétend que la formule est simple. Facile à dire pour lui.", "*marque un paragraphe contradictoire et pose un second volume à côté.*"},
}
for key, lines in pairs(travelAndStudy) do
    local entry = assert(root.texts[key],key)
    add(entry.gruppe,lines)
    if entry.ziel and #entry.ziel>0 then add(entry.ziel,lines) end
end
local ambientVoices = {
    GNOME = {"Mon expérience n'a pas été évacuée aujourd'hui. Un record personnel.", "*compte les boutons intacts de l'appareil et sourit.*"},
    HUMAN = {"La question essentielle d'un cours est souvent posée après sa fin.", "*glisse une note entre deux pages du manuel.*"},
    HIGH_ELF = {"Une formule ancienne peut encore poser une question nouvelle.", "*suit du regard l'encre pâlie d'une ancienne annotation.*"},
    BLOODELF = {"Le plus beau sceau ne vaut rien si personne ne comprend son rôle.", "*aligne deux cristaux irréguliers et observe les intervalles.*"},
    NIGHTELF = {"Le savoir seul ne prévient pas les erreurs anciennes. Il faut la mémoire.", "*éteint doucement un signe avant qu'il ne trouble l'obscurité du bosquet.*"},
    UNDEAD = {"Ma carrière académique a hélas survécu à ma carrière biologique.", "*époussette un volume et observe la poussière sur ses doigts osseux.*"},
    TROLL = {"Une rune sans histoire n'est qu'une jolie griffure.", "*tourne un talisman et fredonne son propre rythme.*"},
    ORC = {"La force d'esprit se révèle aussi lorsqu'on choisit de ne pas lancer un sort.", "*ferme le grimoire et observe les alentours en silence.*"},
    DRAENEI = {"Les étoiles changent de place. Notre responsabilité demeure.", "*tourne lentement un cristal jusqu'à la rencontre de deux points lumineux.*"},
    DWARF = {"J'ai vérifié la formule trois fois. La bière une seule, mais la gorgée était plus grande.", "*essuie une tache de bière au bord d'un croquis runique.*"},
    NEUTRAL = {"Modifier une formule est plus facile qu'avouer qu'on ne la comprend pas.", "*laisse un point lumineux flotter au-dessus d'une page blanche et réfléchit.*"},
}
for race, lines in pairs(ambientVoices) do add(assert(root.ambient[race],race),lines) end
