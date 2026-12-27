-- Quests > Blackrock Spire  (local build, test version, 0.7.0)
-- Quest IDs, NPCs and coordinates come from QuestieDB Forever, rewards from Wowhead Forever
-- and outof.games. Not played in game yet. Spots the data doesn't have are marked in the step text.
--
--   Blood of the Black Dragon Champion - Drakefire Amulet (Onyxia attunement)
--   For The Horde! - Blackhand's Breadth / Mark of Tyranny
local _, ns = ...
if not ns.enabled then return end
local GROUP = ns.GROUP

-------------------------------------------------------------------------------
-- Blackrock Spire > Blood of the Black Dragon Champion - Drakefire Amulet (Onyxia attunement)
--    Continues after For The Horde!: Rexxar's chain to the Onyxia attunement. Several ELITE dragons.
-------------------------------------------------------------------------------
RXPGuides.RegisterGuide(GROUP, [[
#forever
#version 2
<< Horde
#subgroup Blackrock Spire
#name Blood of the Black Dragon Champion - Drakefire Amulet (Onyxia attunement)

step
    .goto Orgrimmar,31.7,37.8
    >>Talk to |cRXP_FRIENDLY_Thrall|r
    >>|cRXP_WARN_Chain reward:|r |cff0070dd|Hitem:16309|h[Drakefire Amulet]|h|r
    .accept 6566 >>Accept What the Wind Carries
    .target Thrall
step
    .goto Orgrimmar,31.8,37.8
    >>Listen to Thrall.
    .complete 6566,1
step
    .goto Orgrimmar,31.7,37.8
    >>Talk to |cRXP_FRIENDLY_Thrall|r
    .turnin 6566 >>Turn in What the Wind Carries
    .accept 6567 >>Accept The Champion of the Horde
    .target Thrall
step
    .goto Desolace,54,2
    >>Talk to |cRXP_FRIENDLY_Rexxar|r
    >>Seek out Rexxar. The Warchief has instructed you as to his whereabouts. Search the paths of Desolace, between the Stonetalon Mountains and Feralas.
    .turnin 6567 >>Turn in The Champion of the Horde
    .accept 6568 >>Accept The Testament of Rexxar
    .target Rexxar
step
    .goto Western Plaguelands,50.8,77.8
    >>Talk to |cRXP_FRIENDLY_Myranda the Hag|r
    >>Deliver Rexxar's Letter to Myranda the Hag in the Western Plaguelands.
    .turnin 6568 >>Turn in The Testament of Rexxar
    .accept 6569 >>Accept Oculus Illusions
    .target Myranda the Hag
step
    .goto Searing Gorge,34.8,85.3
    >>Travel to Blackrock Spire and collect 20 Black Dragonspawn Eyes. Return to Myranda the Hag when the task is complete.
    >>Get |cRXP_LOOT_Black Dragonspawn Eye|r from |cRXP_ENEMY_Rage Talon Dragonspawn|r, |cRXP_ENEMY_Overlord Wyrmthalak|r, |cRXP_ENEMY_Rage Talon Flamescale|r, |cRXP_ENEMY_Rookery Guardian|r inside Blackrock Spire
    >>|cRXP_WARN_Rage Talon Dragonspawn is a level 58 ELITE. Overlord Wyrmthalak is a level 60 ELITE. Rage Talon Flamescale is a level 58 ELITE. Rookery Guardian is a level 58 ELITE. This is a dungeon: go with a group.|r
    .complete 6569,1
    .mob Rage Talon Dragonspawn
    .mob Overlord Wyrmthalak
    .mob Rage Talon Flamescale
    .mob Rookery Guardian
step
    .goto Western Plaguelands,50.8,77.8
    >>Talk to |cRXP_FRIENDLY_Myranda the Hag|r
    .turnin 6569 >>Turn in Oculus Illusions
    .accept 6570 >>Accept Emberstrife
    .target Myranda the Hag
step
    .goto Dustwallow Marsh,56.7,87.7
    >>Talk to |cRXP_FRIENDLY_Emberstrife|r
    >>Travel to the Wyrmbog in Dustwallow Marsh and seek out Emberstrife's Den. Once inside, wear the Amulet of Draconic Subversion and speak with Emberstrife.
    .turnin 6570 >>Turn in Emberstrife
    .accept 6582 >>Accept The Test of Skulls, Scryer
    .accept 6583 >>Accept The Test of Skulls, Somnus
    .accept 6584 >>Accept The Test of Skulls, Chronalis
    .target Emberstrife
step
    .goto Winterspring,52.7,55.9
    >>You must find the blue dragonflight drake champion, Scryer, and slay him. Pry his skull from his corpse and return it to Emberstrife. You know that Scryer can be found in Winterspring.
    >>Get |cRXP_LOOT_The Skull of Scryer|r from |cRXP_ENEMY_Scryer|r, |cRXP_ENEMY_Icemaw|r
    >>|cRXP_WARN_Scryer is a level 60 ELITE.|r
    .complete 6582,1
    .mob Scryer
    .mob Icemaw
step
    .goto Swamp of Sorrows,76,66.6
    >>Destroy the drake champion of the Green Flight, Somnus. Take his skull and return it to Emberstrife.
    >>Get |cRXP_LOOT_The Skull of Somnus|r from |cRXP_ENEMY_Somnus|r
    >>|cRXP_WARN_Somnus is a level 62 ELITE.|r
    .complete 6583,1
    .mob Somnus
step
    .goto Tanaris,64.2,48.5
    >>Guarding the Caverns of Time in the Tanaris Desert is Chronalis, child of Nozdormu. Destroy him and return his skull to Emberstrife.
    >>Get |cRXP_LOOT_The Skull of Chronalis|r from |cRXP_ENEMY_Chronalis|r
    >>|cRXP_WARN_Chronalis is a level 61 ELITE.|r
    .complete 6584,1
    .mob Chronalis
step
    .goto Dustwallow Marsh,56.7,87.7
    >>Talk to |cRXP_FRIENDLY_Emberstrife|r
    .turnin 6582 >>Turn in The Test of Skulls, Scryer
    .turnin 6583 >>Turn in The Test of Skulls, Somnus
    .turnin 6584 >>Turn in The Test of Skulls, Chronalis
    .accept 6585 >>Accept The Test of Skulls, Axtroz
    .target Emberstrife
step
    .goto Wetlands,81.8,48.2
    >>Travel to Grim Batol and track down Axtroz, drake champion of the Red Flight. Destroy him and take his skull. Return the skull to Emberstrife.
    >>Get |cRXP_LOOT_The Skull of Axtroz|r from |cRXP_ENEMY_Axtroz|r
    >>|cRXP_WARN_Axtroz is a level 62 ELITE.|r
    .complete 6585,1
    .mob Axtroz
step
    .goto Dustwallow Marsh,56.7,87.7
    >>Talk to |cRXP_FRIENDLY_Emberstrife|r
    .turnin 6585 >>Turn in The Test of Skulls, Axtroz
    .accept 6601 >>Accept Ascension...
    .target Emberstrife
step
    .goto Desolace,54,2
    >>Talk to |cRXP_FRIENDLY_Rexxar|r
    >>It would appear as if the charade is over. You know that the Amulet of Draconic Subversion that Myranda the Hag created for you will not function inside Blackrock Spire. Perhaps you should find Rexxar and explain your predicament. Show him the Dull |cff0070dd|Hitem:16309|h[Drakefire Amulet]|h|r. Hopefully he will know what to do next.
    .turnin 6601 >>Turn in Ascension...
    .accept 6602 >>Accept Blood of the Black Dragon Champion
    .target Rexxar
step
    .goto Searing Gorge,34.8,85.3
    >>Travel to Blackrock Spire and slay General Drakkisath. Gather his blood and return it to Rexxar.
    >>Get |cRXP_LOOT_Blood of the Black Dragon Champion|r from |cRXP_ENEMY_General Drakkisath|r inside Blackrock Spire
    >>|cRXP_WARN_General Drakkisath is a level 62 BOSS. This is a dungeon: go with a group.|r
    .complete 6602,1
    .mob General Drakkisath
step
    .goto Desolace,54,2
    >>Talk to |cRXP_FRIENDLY_Rexxar|r
    .turnin 6602 >>Turn in Blood of the Black Dragon Champion
    .target Rexxar
]])

-------------------------------------------------------------------------------
-- Blackrock Spire > For The Horde! - Blackhand's Breadth / Mark of Tyranny
-------------------------------------------------------------------------------
RXPGuides.RegisterGuide(GROUP, [[
#forever
#version 2
<< Horde
#subgroup Blackrock Spire
#name For The Horde! - Blackhand's Breadth / Mark of Tyranny
#next Blood of the Black Dragon Champion - Drakefire Amulet (Onyxia attunement)

step
    .goto Badlands,5.8,47.5
    >>Go to Kargath in the Badlands and talk to |cRXP_FRIENDLY_Warlord Goretooth|r
    >>|cRXP_WARN_Chain reward: |r|cff0070dd|Hitem:13965|h[Blackhand's Breadth]|h|r|cRXP_WARN_ (trinket, +1% crit, Forever adds Use: +5% crit for 20 sec), |r|cff0070dd|Hitem:13966|h[Mark of Tyranny]|h|r|cRXP_WARN_ or |r|cff0070dd|Hitem:13968|h[Eye of the Beast]|h|r
    .accept 4903 >>Accept Warlord's Command
    .target Warlord Goretooth
step
    .goto Burning Steppes,29.4,38.3
    >>Lower Blackrock Spire (5-man): kill |cRXP_ENEMY_Highlord Omokk|r, |cRXP_ENEMY_War Master Voone|r and |cRXP_ENEMY_Overlord Wyrmthalak|r, and find the |cRXP_LOOT_Important Blackrock Documents|r (|cRXP_PICK_Inconspicuous Documents|r, which spawn in one of several spots)
    .complete 4903,1
    .complete 4903,2
    .complete 4903,3
    .complete 4903,4
step
    .goto Badlands,5.8,47.5
    .turnin 4903 >>Turn in Warlord's Command
    .accept 4941 >>Accept Eitrigg's Wisdom
    .target Warlord Goretooth
step
    .goto Orgrimmar,34.1,39.3
    >>Go to Grommash Hold in Orgrimmar and talk to |cRXP_FRIENDLY_Eitrigg|r
    .complete 4941,1
    .target Eitrigg
step
    .goto Orgrimmar,31.7,37.8
    >>Talk to |cRXP_FRIENDLY_Thrall|r
    .turnin 4941 >>Turn in Eitrigg's Wisdom
    .accept 4974 >>Accept For The Horde!
    .target Thrall
step
    .goto Burning Steppes,29.4,38.3
    >>Upper Blackrock Spire: kill |cRXP_ENEMY_Warchief Rend Blackhand|r (after the Gyth event) and take his head
    >>|cRXP_WARN_In Classic, UBRS was a 10-player dungeon and the door needed the Seal of Ascension; check how Forever handles it.|r
    .complete 4974,1
step
    .goto Orgrimmar,31.7,37.8
    >>Bring the head to |cRXP_FRIENDLY_Thrall|r and pick |cff0070dd|Hitem:13965|h[Blackhand's Breadth]|h|r
    .turnin 4974 >>Turn in For The Horde!
    .target Thrall
]])
