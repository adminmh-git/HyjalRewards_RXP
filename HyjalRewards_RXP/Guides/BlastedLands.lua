-- Quests > Blasted Lands  (local build, test version, 0.7.0)
-- Quest IDs, NPCs and coordinates come from QuestieDB Forever, rewards from Wowhead Forever
-- and outof.games. Not played in game yet. Spots the data doesn't have are marked in the step text.
--
--   Fallen Hero chain - Demon Hide Sack
local _, ns = ...
if not ns.enabled then return end
local GROUP = ns.GROUP

-------------------------------------------------------------------------------
-- Blasted Lands > Fallen Hero chain - Demon Hide Sack
--    Long: Swamp of Sorrows -> Blasted Lands -> Azshara -> Stranglethorn -> Blasted Lands.
--    The three amulet bosses and Razelikh are elites (group).
-------------------------------------------------------------------------------
RXPGuides.RegisterGuide(GROUP, [[
#forever
#version 2
<< Horde
#subgroup Blasted Lands
#name Fallen Hero chain - Demon Hide Sack

step
    .goto Swamp of Sorrows,34.3,66.1
    >>Go to the |cRXP_FRIENDLY_Fallen Hero of the Horde|r at the border between the Swamp of Sorrows and the Blasted Lands and listen to his story
    >>|cRXP_WARN_Chain reward:|r |cff1eff00|Hitem:10959|h[Demon Hide Sack]|h|r
    >>|cRXP_WARN_Final reward of this long chain: |r|cff1eff00|Hitem:10959|h[Demon Hide Sack]|h|r|cRXP_WARN_ (16-slot bag), |r|cff1eff00|Hitem:10778|h[Necklace of Sanctuary]|h|r|cRXP_WARN_ and |r|cff1eff00|Hitem:10779|h[Demon's Blood]|h|r
    .accept 2784 >>Accept Fall From Grace
    .complete 2784,1
    .target Fallen Hero of the Horde
step
    .goto Swamp of Sorrows,34.3,66.1
    .turnin 2784 >>Turn in Fall From Grace
    .accept 2621 >>Accept The Disgraced One
    .target Fallen Hero of the Horde
step
    .goto Swamp of Sorrows,47.8,54.9
    >>Ride to Stonard and talk to |cRXP_FRIENDLY_Dispatch Commander Ruag|r
    .turnin 2621 >>Turn in The Disgraced One
    .accept 2622 >>Accept The Missing Orders
    .target Dispatch Commander Ruag
step
    .goto Swamp of Sorrows,45.0,57.4
    >>Talk to |cRXP_FRIENDLY_Bengor|r in Stonard
    .turnin 2622 >>Turn in The Missing Orders
    .accept 2623 >>Accept The Swamp Talker
    .target Bengor
step
    .goto Swamp of Sorrows,64.0,83.7
    >>Kill |cRXP_ENEMY_Swamp Talkers|r in the south-east of the swamp until you have the |cRXP_LOOT_Warchief's Orders|r
    .complete 2623,1
    .mob Swamp Talker
step
    .goto Swamp of Sorrows,34.3,66.1
    >>Back to the |cRXP_FRIENDLY_Fallen Hero of the Horde|r. Listen to the rest of his story.
    .turnin 2623 >>Turn in The Swamp Talker
    .accept 2801 >>Accept A Tale of Sorrow
    .complete 2801,1
    .target Fallen Hero of the Horde
step
    .goto Swamp of Sorrows,34.3,66.1
    .turnin 2801 >>Turn in A Tale of Sorrow
    .accept 2681 >>Accept The Stones That Bind Us
    .target Fallen Hero of the Horde
step
    .goto Blasted Lands,42.5,12.5
    >>The Stones That Bind Us: click a |cRXP_PICK_Stone of Binding|r, kill the servant that appears and stay near the stone. Start with |cRXP_ENEMY_Grol|r's stones in the north (41.5,13.1 and 43.6,11.9; a third one is at 49.9,43.9).
    .complete 2681,2
    .mob Servant of Grol
step
    .goto Blasted Lands,41.3,39.7
    >>Free 3 |cRXP_ENEMY_Servants of Sevine|r at the stones in the west (38.1,33.5 / 41.3,39.7 / 42.8,41.4)
    .complete 2681,4
    .mob Servant of Sevine
step
    .goto Blasted Lands,57.4,54.4
    >>Free 9 |cRXP_ENEMY_Servants of Razelikh|r at the seven stones around the middle-south (between 51,48 and 64,60)
    .complete 2681,1
    .mob Servant of Razelikh
step
    .goto Blasted Lands,64.0,40.5
    >>Free 3 |cRXP_ENEMY_Servants of Allistarj|r at the stones in the east (64.9,34.5 / 63.9,40.5 / 64.5,46.8)
    .complete 2681,3
    .mob Servant of Allistarj
step
    .goto Swamp of Sorrows,34.3,66.1
    >>Back to the |cRXP_FRIENDLY_Fallen Hero of the Horde|r
    .turnin 2681 >>Turn in The Stones That Bind Us
    .accept 2702 >>Accept Heroes of Old
    .target Fallen Hero of the Horde
step
    .goto Swamp of Sorrows,33.5,66.0
    >>Talk to |cRXP_FRIENDLY_Corporal Thund Splithoof|r right next to him, then open the |cRXP_PICK_Spectral Lockbox|r (33.3,66.2)
    .turnin 2702 >>Turn in Heroes of Old
    .accept 2701 >>Accept Heroes of Old
    .turnin 2701 >>Open the Spectral Lockbox
    .target Corporal Thund Splithoof
step
    .goto Swamp of Sorrows,34.3,66.1
    .accept 2721 >>Accept Kirith
    .target Fallen Hero of the Horde
step
    .goto Blasted Lands,68.8,31.1
    >>Find out what became of Kirith in the east of the Blasted Lands. Talk to the |cRXP_FRIENDLY_Spirit of Kirith|r.
    >>|cRXP_WARN_If only a demon (Kirith the Damned) is there, kill it first; the spirit appears afterwards.|r
    .turnin 2721 >>Turn in Kirith
    .accept 2743 >>Accept The Cover of Darkness
    .target Spirit of Kirith
step
    .goto Swamp of Sorrows,34.3,66.1
    .turnin 2743 >>Turn in The Cover of Darkness
    .accept 2744 >>Accept The Demon Hunter
    .target Fallen Hero of the Horde
step
    .goto Azshara,60.8,66.3
    >>Travel to Azshara and talk to |cRXP_FRIENDLY_Loramus Thalipedes|r. Listen to his story and wait while he breaks the ward.
    .turnin 2744 >>Turn in The Demon Hunter
    .accept 3141 >>Accept Loramus
    .complete 3141,1
    .target Loramus Thalipedes
step
    .goto Azshara,60.8,66.3
    .turnin 3141 >>Turn in Loramus
    .accept 3508 >>Accept Breaking the Ward
    .target Loramus Thalipedes
step
    .goto Azshara,60.8,66.3
    >>Wait until Loramus has finished the enlightenment spell
    .turnin 3508 >>Turn in Breaking the Ward
    .accept 3509 >>Accept The Name of the Beast
    .target Loramus Thalipedes
step
    .goto Azshara,77.1,42.8
    >>Find the Temple of Arkkoran at the water's edge in the east and talk to |cRXP_FRIENDLY_Lord Arkkoroc|r
    .turnin 3509 >>Turn in The Name of the Beast
    .accept 3510 >>Accept The Name of the Beast
    .target Lord Arkkoroc
step
    .goto Azshara,56.7,44.8
    >>Kill the hydra |cRXP_ENEMY_Hetaera|r and loot all three of her heads
    .complete 3510,1
    .complete 3510,2
    .complete 3510,3
    .mob Hetaera
step
    .goto Azshara,77.1,42.8
    .turnin 3510 >>Turn in The Name of the Beast
    .accept 3511 >>Accept The Name of the Beast
    .target Lord Arkkoroc
step
    .goto Azshara,60.8,66.3
    >>Back to |cRXP_FRIENDLY_Loramus Thalipedes|r
    .turnin 3511 >>Turn in The Name of the Beast
    .accept 3602 >>Accept Azsharite
    .target Loramus Thalipedes
step
    .goto Azshara,54.5,83.8
    >>Mine 20 |cRXP_LOOT_Crystallized Azsharite|r from the |cRXP_PICK_Azsharite Formations|r in southern Azshara (between roughly 45,69 and 64,90). The Felhound helps you sniff out hidden deposits.
    .complete 3602,1
step
    .goto Azshara,60.8,66.3
    .turnin 3602 >>Turn in Azsharite
    .accept 3621 >>Accept The Formation of Felbane
    .target Loramus Thalipedes
step
    .goto Stranglethorn Vale,50.6,20.5
    >>Take the shipment to |cRXP_FRIENDLY_Galvan the Ancient|r in northern Stranglethorn and wait while he forges the weapons
    .turnin 3621 >>Turn in The Formation of Felbane
    .accept 3625 >>Accept Enchanted Azsharite Fel Weaponry
    .complete 3625,1
    .target Galvan the Ancient
step
    .goto Stranglethorn Vale,50.6,20.5
    .turnin 3625 >>Turn in Enchanted Azsharite Fel Weaponry
    .accept 3626 >>Accept Return to the Blasted Lands
    .target Galvan the Ancient
step
    .goto Swamp of Sorrows,34.3,66.1
    >>Back to the |cRXP_FRIENDLY_Fallen Hero of the Horde|r
    .turnin 3626 >>Turn in Return to the Blasted Lands
    .accept 3627 >>Accept Uniting the Shattered Amulet
    .target Fallen Hero of the Horde
step
    .goto Blasted Lands,42.6,13.0
    >>Kill the three elite lieutenants and take their amulets. USE one of the Felbane weapons on each of them first, or they can't be killed: |cRXP_ENEMY_Grol the Destroyer|r (here), |cRXP_ENEMY_Lady Sevine|r (40.8,30.0), |cRXP_ENEMY_Archmage Allistarj|r (66.7,29.2)
    >>|cRXP_WARN_Elites: bring a group. One weapon per boss, so don't waste them.|r
    .use 10696
    .use 10697
    .use 10698
    .complete 3627,1
    .complete 3627,2
    .complete 3627,3
    .mob Grol the Destroyer
    .mob Lady Sevine
    .mob Archmage Allistarj
step
    .goto Swamp of Sorrows,34.3,66.1
    .turnin 3627 >>Turn in Uniting the Shattered Amulet
    .accept 3628 >>Accept You Are Rakh'likh, Demon
    .target Fallen Hero of the Horde
step
    .goto Blasted Lands,48.2,23.1
    >>Use the |cRXP_PICK_Rune of the Defiler|r next to the |cRXP_FRIENDLY_Deathly Usher|r to teleport to the top of the mountain. Use the |cRXP_LOOT_Ward of the Defiler|r at the |cRXP_PICK_Altar of the Defiler|r (47.4,30.5) to summon |cRXP_ENEMY_Razelikh the Defiler|r, then kill him and take the |cRXP_LOOT_Severed Horn of the Defiler|r.
    >>|cRXP_WARN_Elite boss: group strongly recommended.|r
    .use 10757
    .complete 3628,1
    .mob Razelikh the Defiler
step
    .goto Swamp of Sorrows,34.3,66.1
    >>Back to the |cRXP_FRIENDLY_Fallen Hero of the Horde|r: |cff1eff00|Hitem:10959|h[Demon Hide Sack]|h|r, |cff1eff00|Hitem:10778|h[Necklace of Sanctuary]|h|r and |cff1eff00|Hitem:10779|h[Demon's Blood]|h|r
    .turnin 3628 >>Turn in You Are Rakh'likh, Demon
    .target Fallen Hero of the Horde
]])
