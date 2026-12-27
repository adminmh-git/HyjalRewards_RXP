-- Quests > Blackmaw Hold  (local build, test version, 0.7.0)
-- Quest IDs, NPCs and coordinates come from QuestieDB Forever, rewards from Wowhead Forever
-- and outof.games. Not played in game yet. Spots the data doesn't have are marked in the step text.
--
--   Blackmaw Reclamation - Ouroboros Ring
--   [Paladin] The Reliquary of Tyr - Sword of Mourning
local _, ns = ...
if not ns.enabled then return end
local GROUP = ns.GROUP

-------------------------------------------------------------------------------
-- Blackmaw Hold > Blackmaw Reclamation - Ouroboros Ring
--    Forever dungeon in northern Azshara. Blackmaw Reclamation (rings) plus The Twin Bears and A Lost Memento,
--    which are done in the same run. Boss and item spots inside the dungeon are not in the data.
-------------------------------------------------------------------------------
RXPGuides.RegisterGuide(GROUP, [[
#forever
#version 2
<< Horde
#subgroup Blackmaw Hold
#name Blackmaw Reclamation - Ouroboros Ring

step
    .goto Azshara,41.3,20.1
    >>Talk to |cRXP_FRIENDLY_Lorekeeper Nok|r at Ursolan
    >>|cRXP_WARN_Chain reward:|r |cff0070dd|Hitem:260216|h[Ouroboros Ring]|h|r
    .accept 92066 >>Accept The Twin Bears
    .target Lorekeeper Nok
step
    .goto Azshara,42.3,20.1
    >>Talk to |cRXP_FRIENDLY_Gatekeeper Rageroar|r next to him
    >>|cRXP_WARN_If he doesn't offer Blackmaw Reclamation yet, do Blackmaw Counter-Offensive first (Azshara folder) and skip this line for now.|r
    .accept 92065 >>Accept Blackmaw Reclamation
    .target Gatekeeper Rageroar
step
    .goto Azshara,38.6,33.2
    >>Enter Blackmaw Hold: from the old furbolg gate in northern Azshara, follow the long tunnel into the mountain; the portal is at its far end.
    >>Inside: loot the |cRXP_LOOT_Totem of Ursoc|r and the |cRXP_LOOT_Totem of Ursol|r; kill |cRXP_ENEMY_Varrox Bleakhoof|r for his head.
    >>|cRXP_WARN_This is a dungeon: go with a group. Impaan and Varrox can also drop the Feathered Charm Necklace, which starts A Lost Memento.|r
    .complete 92066,1
    .complete 92066,2
    .complete 92065,1
    .mob Varrox Bleakhoof
    .mob Impaan the Imprisoner
step
    .use 249698
    >>If the |cRXP_LOOT_Feathered Charm Necklace|r dropped, right-click it. Otherwise skip this step.
    .accept 92070 >>Accept A Lost Memento
step
    .goto Azshara,42.3,20.1
    >>Back at Ursolan: hand in to |cRXP_FRIENDLY_Lorekeeper Nok|r (pick |cff1eff00|Hitem:279891|h[Guidance of Ursoc]|h|r, the other choice is |cff1eff00|Hitem:279892|h[Wisdom of Ursol]|h|r) and to |cRXP_FRIENDLY_Gatekeeper Rageroar|r (pick |cff0070dd|Hitem:260216|h[Ouroboros Ring]|h|r; the others are |cff0070dd|Hitem:260217|h[Eagle's Head Signet]|h|r, |cff0070dd|Hitem:260218|h[Malefactor's End]|h|r and |cff0070dd|Hitem:260219|h[Engraved Band]|h|r).
    .turnin 92066 >>Turn in The Twin Bears
    .turnin 92065 >>Turn in Blackmaw Reclamation
    .target Lorekeeper Nok
    .target Gatekeeper Rageroar
step
    .goto Azshara,43.2,18.1
    >>Bring the necklace to |cRXP_FRIENDLY_Unele|r at Ursolan for |cff1eff00|Hitem:279893|h[Nama's Cherished Necklace]|h|r
    .isOnQuest 92070
    .turnin 92070 >>Turn in A Lost Memento
    .target Unele
]])

-------------------------------------------------------------------------------
-- Blackmaw Hold > [Paladin] The Reliquary of Tyr - Sword of Mourning
--    Paladin class quest from the Knight of Mourning in Tirisfal Glades.
-------------------------------------------------------------------------------
RXPGuides.RegisterGuide(GROUP, [[
#forever
#version 2
<< Horde Paladin
#subgroup Blackmaw Hold
#name [Paladin] The Reliquary of Tyr - Sword of Mourning

step
    .goto Tirisfal Glades,17.6,67.6
    >>Talk to |cRXP_FRIENDLY_Knight of Mourning|r
    >>|cRXP_WARN_Chain reward:|r |cff0070dd|Hitem:286408|h[Sword of Mourning]|h|r
    .accept 99187 >>Accept The Reliquary of Tyr
    .target Knight of Mourning
step
    .goto Azshara,38.6,33.2
    >>Enter Blackmaw Hold (northern Azshara, through the long tunnel behind the old furbolg gate) and kill |cRXP_ENEMY_Elder Shaman Bloodmane|r for the |cRXP_LOOT_Reliquary of Tyr|r
    >>|cRXP_WARN_This is a dungeon: go with a group.|r
    .complete 99187,1
    .mob Elder Shaman Bloodmane
step
    .goto Tirisfal Glades,17.6,67.6
    >>Talk to |cRXP_FRIENDLY_Knight of Mourning|r
    .turnin 99187 >>Turn in The Reliquary of Tyr
    .target Knight of Mourning
]])
