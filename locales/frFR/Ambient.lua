-- SPDX-License-Identifier: CC-BY-SA-4.0
-- Copyright (c) 2026 Hannes Weichselbaum
--
-- Role-playing dialogue, emote, ambient, and translation text in this
-- file is licensed under the Creative Commons Attribution-ShareAlike
-- 4.0 International License.

local _, addon = ...
addon.localeData.frFR.ambient = {
    GNOME = { "Mes calculs sont presque parfaitement exacts !", "*ajuste un détecteur arcanique bourdonnant.*", "Une explosion inattendue reste une découverte.", "*note une mesure sur la manche de sa robe.*", "L'explosion respectait la tolérance statistique !" },
    HUMAN = { "La discipline est la première leçon de magie.", "*redresse les lignes d'un glyphe arcanique.*", "Le pouvoir sans maîtrise n'est pas un art.", "*referme le grimoire d'un geste réfléchi.*", "Même un archimage reprend les bases chaque matin." },
    HIGH_ELF = { "Les lignes telluriques se souviennent des âges anciens.", "*écoute le murmure d'une magie antique.*", "La patience est plus rare que la puissance.", "*lisse avec respect une page ancienne du grimoire.*", "Même les étoiles pâlissent devant la mémoire de la magie." },
    BLOODELF = { "La précision est la plus pure élégance.", "*dispose soigneusement des cristaux lumineux.*", "Un sort grossier offense les sens.", "*examine d'un œil critique la symétrie du cercle magique.*", "La pratique des arcanes exige grâce et maintien impeccable." },
    NIGHTELF = { "Les étoiles se souviennent de chaque sort imprudent.", "*observe la lumière de la lune dans les feuilles.*", "Une antique puissance exige de la sagesse.", "*trace un signe argenté sur le sol de la forêt.*", "La forêt n'oublie aucun sort imprudent." },
    UNDEAD = { "Mes mains sont froides, mais mes formules sont intactes.", "*époussette un grimoire ancien.*", "Même la mort n'interrompt pas l'étude.", "*observe une étincelle flottante avec un intérêt impassible.*", "Ma concentration est remarquablement stable depuis mon dernier souffle." },
    TROLL = { "Les ancêtres connaissent des voies oubliées des livres.", "*trace un ancien signe dans la poussière.*", "Écoute les esprits avant d'agir.", "*examine soigneusement un lot de talismans étiquetés.*", "La magie sans respect pour les esprits est vide." },
    ORC = { "Une volonté forte maîtrise la magie rebelle.", "*dessine une rune d'un geste assuré.*", "La force sait aussi attendre.", "*presse les doigts jusqu'à faire jaillir une étincelle.*", "Un bon sort exige courage et discernement." },
    DRAENEI = { "La sagesse grandit avec la patience.", "*étudie une constellation de runes flottantes.*", "Que la connaissance nous guide.", "*ordonne les lignes d'un sceau lumineux.*", "La lumière des étoiles guide aussi les arts arcaniques." },
    DWARF = { "Une bonne magie doit résister à la bière renversée.", "*tapote une pierre de mana suspecte.*", "J'ai connu de pires formules et de pires bières.", "*griffonne une rune à côté d'une tache de bière.*", "Un bon sort doit résister à une chope pleine." },
    NEUTRAL = { "*feuillette un grimoire usé.*", "Le mana est limité. Pas ma curiosité.", "*attrape une étincelle flottante.*", "Encore un dernier calcul. Probablement.", "*vérifie les lignes de craie d'un cercle magique.*", "Qui ne connaît pas ses formules ne devrait pas ouvrir de portails." },
}
