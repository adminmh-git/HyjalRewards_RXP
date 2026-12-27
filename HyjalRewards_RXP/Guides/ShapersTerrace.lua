-- Quests > Shaper's Terrace  (local build, test version, 0.7.0)
-- Quest IDs, NPCs and coordinates come from QuestieDB Forever, rewards from Wowhead Forever
-- and outof.games. Not played in game yet. Spots the data doesn't have are marked in the step text.
--
--   Shaper's Terrace quests - Reinforced Muck Protectors, Crystalline Pauldrons
local _, ns = ...
if not ns.enabled then return end
local GROUP = ns.GROUP

-------------------------------------------------------------------------------
-- Shaper's Terrace > Shaper's Terrace quests - Reinforced Muck Protectors, Crystalline Pauldrons
--    Forever dungeon on the northern rim of Un'Goro Crater (entrance and quest data:
--    ForeverDungeonJournal, Attune, QuestieDB).
--    Crystalline Pauldrons: mail, +19 Sta, +0.5% crit, +15 spell power. Spots inside the
--    dungeon are not in the data.
-------------------------------------------------------------------------------
RXPGuides.RegisterGuide(GROUP, [[
#forever
#version 2
<< Horde
#subgroup Shaper's Terrace
#name Shaper's Terrace quests - Reinforced Muck Protectors, Crystalline Pauldrons

step
    .goto Undercity,47.5,73.3
    >>Talk to |cRXP_FRIENDLY_Chemist Fuely|r in the Apothecarium
    >>|cRXP_WARN_Chain reward:|r |cff0070dd|Hitem:279902|h[Reinforced Muck Protectors]|h|r / |cff0070dd|Hitem:279904|h[Crystalline Pauldrons]|h|r
    .accept 97049 >>Accept Essence of Seeping Slimes
    .target Chemist Fuely
step
    .goto Undercity,48.8,69.3
    >>Talk to |cRXP_FRIENDLY_Master Apothecary Faranell|r
    .accept 95926 >>Accept The Dark Crystal
    .target Master Apothecary Faranell
step
    .goto Mulgore,35.0,22.1
    >>Talk to |cRXP_FRIENDLY_Mayena Earthseeker|r in Mulgore.
    .accept 95928 >>Accept Crystalline Elements
    .target Mayena Earthseeker
step
    .goto Un'Goro Crater,48.1,6.1
    >>Climb the stairs to the titan temple on the hill above Marshal's Refuge and enter Shaper's Terrace.
    >>Inside: gather the |cRXP_LOOT_Moist|r, |cRXP_LOOT_Charged|r, |cRXP_LOOT_Noxious|r and |cRXP_LOOT_Fiery Crystal|r; kill |cRXP_ENEMY_Seeping Slimes|r in the pools by the colorless Achromatic Crystal for 8 |cRXP_LOOT_Seeping Slime Essence|r; take a |cRXP_LOOT_Drained Crystal Fragment|r near that crystal.
    >>|cRXP_WARN_This is a dungeon: go with a group.|r
    .complete 95928,1
    .complete 95928,2
    .complete 95928,3
    .complete 95928,4
    .complete 97049,1
    .complete 95926,1
    .mob Seeping Slime
step
    .goto Undercity,47.5,73.3
    >>Return to |cRXP_FRIENDLY_Chemist Fuely|r and pick |cff0070dd|Hitem:279902|h[Reinforced Muck Protectors]|h|r (legs). The other choice is |cff0070dd|Hitem:279932|h[Slime-Resistant Shroud]|h|r.
    .turnin 97049 >>Turn in Essence of Seeping Slimes
    .target Chemist Fuely
step
    .goto Undercity,48.8,69.3
    >>Return to |cRXP_FRIENDLY_Master Apothecary Faranell|r. Rewards: |cff0070dd|Hitem:279908|h[Crystal-Infused Cleaver]|h|r, |cff0070dd|Hitem:279910|h[Beastslayer's Trident]|h|r or |cff0070dd|Hitem:279912|h[Faintly Glowing Orb]|h|r.
    .turnin 95926 >>Turn in The Dark Crystal
    .target Master Apothecary Faranell
step
    .goto Mulgore,35.0,22.1
    >>Return to |cRXP_FRIENDLY_Mayena Earthseeker|r and pick |cff0070dd|Hitem:279904|h[Crystalline Pauldrons]|h|r. The other choice is |cff0070dd|Hitem:279906|h[Potent Treads]|h|r.
    .turnin 95928 >>Turn in Crystalline Elements
    .target Mayena Earthseeker
]])
