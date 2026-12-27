-- Quests > Azshara  (local build, test version, 0.7.0)
-- Quest IDs, NPCs and coordinates come from QuestieDB Forever, rewards from Wowhead Forever
-- and outof.games. Not played in game yet. Spots the data doesn't have are marked in the step text.
--
--   Blackmaw Counter-Offensive - Cliff Walker's Cinch
--   Deadliest Catch - A Bigger Shield / Panic Hands / Bad Hat
local _, ns = ...
if not ns.enabled then return end
local GROUP = ns.GROUP

-------------------------------------------------------------------------------
-- Azshara > Blackmaw Counter-Offensive - Cliff Walker's Cinch
-------------------------------------------------------------------------------
RXPGuides.RegisterGuide(GROUP, [[
#forever
#version 2
<< Horde
#subgroup Azshara
#name Blackmaw Counter-Offensive - Cliff Walker's Cinch

step
    .goto Felwood,65.2,2.7
    >>Go to Timbermaw Hold in northern Felwood and talk to |cRXP_FRIENDLY_Gorn One Eye|r
    >>|cRXP_WARN_Chain reward:|r |cff0070dd|Hitem:260184|h[Cliff Walker's Cinch]|h|r
    >>|cRXP_WARN_The Timbermaw furbolgs must not be hostile to you. Reward choice: |r|cff0070dd|Hitem:260184|h[Cliff Walker's Cinch]|h|r|cRXP_WARN_ (plate belt, +17 Str, +8 Agi, +9 Sta) or |r|cff0070dd|Hitem:260185|h[Hippogryph Hide Boots]|h|r|cRXP_WARN_ (mail, +17 Str, +9 Sta).|r
    .accept 86814 >>Accept Blackmaw Counter-Offensive
    .target Gorn One Eye
step
    .goto Azshara,66.9,18.9
    >>Travel to the Legashi Stronghold in north-east Azshara. Plant the |cRXP_LOOT_Timbermaw War Banner|r there, then kill |cRXP_ENEMY_Prince Halanox|r.
    >>|cRXP_WARN_His spawn points spread between roughly 64,18 and 68,20.|r
    .use 235518
    .complete 86814,1
    .mob Prince Halanox
step
    .goto Azshara,42.3,20.1
    >>Report to |cRXP_FRIENDLY_Gatekeeper Rageroar|r at Ursolan and pick |cff0070dd|Hitem:260184|h[Cliff Walker's Cinch]|h|r
    .turnin 86814 >>Turn in Blackmaw Counter-Offensive
    .target Gatekeeper Rageroar
]])

-------------------------------------------------------------------------------
-- Azshara > Deadliest Catch - A Bigger Shield / Panic Hands / Bad Hat
--    Kurll at Valormok.
-------------------------------------------------------------------------------
RXPGuides.RegisterGuide(GROUP, [[
#forever
#version 2
<< Horde
#subgroup Azshara
#name Deadliest Catch - A Bigger Shield / Panic Hands / Bad Hat

step
    .goto Azshara,21.8,52.1
    >>Talk to |cRXP_FRIENDLY_Kurll|r
    >>|cRXP_WARN_Chain reward:|r |cff0070dd|Hitem:260210|h[A Bigger Shield]|h|r / |cff0070dd|Hitem:260211|h[Panic Hands]|h|r / |cff0070dd|Hitem:260212|h[Bad Hat]|h|r
    .accept 91611 >>Accept Deadliest Catch
    .target Kurll
step
    .goto Azshara,61.1,52.2
    >>Bring a Mammoth Shark Steak to Kurll at Valormok.
    >>Get |cRXP_LOOT_Mammoth Shark Steak|r from |cRXP_ENEMY_Mammoth Shark|r, |cRXP_ENEMY_Ravenous Shark|r
    >>|cRXP_WARN_Mammoth Shark is a level 54 ELITE. Ravenous Shark is a level 63 ELITE. Spawns spread between roughly 61,5 and 81,94.|r
    .complete 91611,1
    .mob Mammoth Shark
    .mob Ravenous Shark
step
    .goto Azshara,21.8,52.1
    >>Talk to |cRXP_FRIENDLY_Kurll|r
    .turnin 91611 >>Turn in Deadliest Catch
    .target Kurll
]])
