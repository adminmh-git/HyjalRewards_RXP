-- Quests > Un'Goro Crater  (local build, test version, 0.7.0)
-- Quest IDs, NPCs and coordinates come from QuestieDB Forever, rewards from Wowhead Forever
-- and outof.games. Not played in game yet. Spots the data doesn't have are marked in the step text.
--
--   It's Dangerous to Go Alone - Linken's Sword of Mastery
local _, ns = ...
if not ns.enabled then return end
local GROUP = ns.GROUP

-------------------------------------------------------------------------------
-- Un'Goro Crater > It's Dangerous to Go Alone - Linken's Sword of Mastery
--    Linken's chain, from the wrecked raft in Un'Goro to It's Dangerous to Go Alone.
-------------------------------------------------------------------------------
RXPGuides.RegisterGuide(GROUP, [[
#forever
#version 2
<< Horde
#subgroup Un'Goro Crater
#name It's Dangerous to Go Alone - Linken's Sword of Mastery

step
    .goto Un'Goro Crater,63.0,68.6
    >>Click |cRXP_PICK_A Wrecked Raft|r
    >>|cRXP_WARN_Chain reward:|r |cff0070dd|Hitem:11902|h[Linken's Sword of Mastery]|h|r
    .accept 3844 >>Accept It's a Secret to Everybody
step
    .goto Un'Goro Crater,63.1,69.1
    >>Click |cRXP_PICK_A Small Pack|r
    >>Look around in the pond for a clue about who this wrecked raft may belong to.
    .turnin 3844 >>Turn in It's a Secret to Everybody
    .accept 3845 >>Accept It's a Secret to Everybody
step
    >>Right-click |cRXP_LOOT_A Small Pack|r and keep the items inside; they belong to Linken in Marshal's Refuge
    .use 11107
    .complete 3845,1
    .complete 3845,2
    .complete 3845,3
step
    .goto Un'Goro Crater,44.7,8.1
    >>Talk to |cRXP_FRIENDLY_Linken|r
    .turnin 3845 >>Turn in It's a Secret to Everybody
    .accept 3908 >>Accept It's a Secret to Everybody
    .target Linken
step
    .goto Winterspring,31.3,45.2
    >>Talk to |cRXP_FRIENDLY_Donova Snowden|r
    >>Take Linken's Sword to Donova Snowden in Winterspring.
    .turnin 3908 >>Turn in It's a Secret to Everybody
    .accept 3909 >>Accept The Videre Elixir
    .target Donova Snowden
step
    .goto Feralas,45.1,25.6
    >>Seek out Gregan Brewspewer in northern Feralas. From him, learn how you may acquire the Videre Elixir, then return to Donova Snowden in Winterspring.
    >>Get |cRXP_LOOT_Videre Elixir|r from |cRXP_FRIENDLY_Gregan Brewspewer|r
    .complete 3909,1
step
    .goto Winterspring,31.3,45.2
    >>Talk to |cRXP_FRIENDLY_Donova Snowden|r
    .turnin 3909 >>Turn in The Videre Elixir
    .accept 3912 >>Accept Meet at the Grave
    .target Donova Snowden
step
    .goto Tanaris,53.9,23.3
    >>Talk to |cRXP_FRIENDLY_Gaeriyan|r
    >>Go to the graveyard outside Gadgetzan, and use the Videre Elixir. Follow the rest of Donova's instructions to find Gaeriyan.
    .turnin 3912 >>Turn in Meet at the Grave
    .accept 3913 >>Accept A Grave Situation
    .target Gaeriyan
step
    .goto Tanaris,53.8,29.1
    >>Click |cRXP_PICK_A Conspicuous Gravestone|r
    >>Resurrect, then look for the gravestone that Gaeriyan told you to find.
    .turnin 3913 >>Turn in A Grave Situation
    .accept 3914 >>Accept Linken's Sword
step
    .goto Un'Goro Crater,44.7,8.1
    >>Talk to |cRXP_FRIENDLY_Linken|r
    >>Deliver Linken's Superior Sword to Linken in Un'Goro Crater.
    .turnin 3914 >>Turn in Linken's Sword
    .accept 3941 >>Accept A Gnome's Assistance
    .target Linken
step
    .goto Un'Goro Crater,41.9,2.7
    >>Talk to |cRXP_FRIENDLY_J.D. Collie|r
    >>Find J.D. Collie in the cave at Marshal's Refuge.
    .turnin 3941 >>Turn in A Gnome's Assistance
    .accept 3942 >>Accept Linken's Memory
    .target J.D. Collie
step
    .goto Felwood,51.4,81.5
    >>Talk to |cRXP_FRIENDLY_Eridan Bluewind|r
    >>Find Eridan Bluewind in southern Felwood.
    .turnin 3942 >>Turn in Linken's Memory
    .accept 4084 >>Accept Silver Heart
    .target Eridan Bluewind
step
    .goto Felwood,57.6,17.8
    >>Collect 11 Silvery Claws and 1 Irontree Heart for Eridan Bluewind in Felwood.
    >>Get |cRXP_LOOT_Silvery Claws|r from |cRXP_ENEMY_Angerclaw Bear|r, |cRXP_ENEMY_Angerclaw Grizzly|r, |cRXP_ENEMY_Angerclaw Mauler|r, |cRXP_ENEMY_Felpaw Wolf|r
    >>|cRXP_WARN_Spawns spread between roughly 49,6 and 64,28.|r
    .complete 4084,1
    .mob Angerclaw Bear
    .mob Angerclaw Grizzly
    .mob Angerclaw Mauler
    .mob Felpaw Wolf
step
    .goto Felwood,48.7,20.4
    >>Get |cRXP_LOOT_Irontree Heart|r from |cRXP_ENEMY_Irontree Wanderer|r, |cRXP_ENEMY_Irontree Stomper|r
    >>|cRXP_WARN_Spawns spread between roughly 46,20 and 53,23.|r
    .complete 4084,2
    .mob Irontree Wanderer
    .mob Irontree Stomper
step
    .goto Felwood,51.4,81.5
    >>Talk to |cRXP_FRIENDLY_Eridan Bluewind|r
    .turnin 4084 >>Turn in Silver Heart
    .accept 4005 >>Accept Aquementas
    .target Eridan Bluewind
step
    .goto Tanaris,70.4,49.9
    >>Take the Book of Aquor, the Silvery Claws, and the Irontree Heart to Tanaris. Use the Book of Aquor to summon Aquementas. After you have the completed totem, take it to J.D. Collie in Marshal's Refuge.
    >>Get |cRXP_LOOT_Silver Totem of Aquementas|r from |cRXP_ENEMY_Aquementas|r
    .complete 4005,1
    .mob Aquementas
step
    .goto Un'Goro Crater,41.9,2.7
    >>Talk to |cRXP_FRIENDLY_J.D. Collie|r
    .turnin 4005 >>Turn in Aquementas
    .accept 3961 >>Accept Linken's Adventure
    .target J.D. Collie
step
    .goto Un'Goro Crater,44.7,8.1
    >>Talk to |cRXP_FRIENDLY_Linken|r
    >>Take the Silver Totem of Aquementas to Linken in Marshal's Refuge.
    .turnin 3961 >>Turn in Linken's Adventure
    .accept 3962 >>Accept It's Dangerous to Go Alone
    .target Linken
step
    .goto Un'Goro Crater,49.4,49.3
    >>Travel to Fire Plume Ridge, south of Marshal's Refuge. Find Blazerunner and use the totem to remove his protective aura. Once he has been defeated, acquire the Golden Flame from the cave.
    >>Kill |cRXP_ENEMY_Blazerunner|r
    >>|cRXP_WARN_Blazerunner is a level 56 ELITE.|r
    .complete 3962,1
    .mob Blazerunner
step
    .goto Un'Goro Crater,50.3,50.0
    >>Get |cRXP_LOOT_Golden Flame|r from |cRXP_PICK_Ornate Chest|r
    .complete 3962,2
step
    .goto Un'Goro Crater,44.7,8.1
    >>Talk to |cRXP_FRIENDLY_Linken|r
    .turnin 3962 >>Turn in It's Dangerous to Go Alone
    .target Linken
]])
