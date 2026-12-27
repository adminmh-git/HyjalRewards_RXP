-- Quests > Stratholme  (local build, test version, 0.7.0)
-- Quest IDs, NPCs and coordinates come from QuestieDB Forever, rewards from Wowhead Forever
-- and outof.games. Not played in game yet. Spots the data doesn't have are marked in the step text.
--
--   Aurius' Reckoning - Will of the Martyr / Blood of the Martyr
--   Ramstein - Royal Seal of Alexis
--   The Active Agent - Seal of the Dawn
--   The Argent Hold - Argent Defender / Argent Avenger
--   [Paladin] A Thane's Gratitude - Hammer of the Fallen Thane
local _, ns = ...
if not ns.enabled then return end
local GROUP = ns.GROUP

-------------------------------------------------------------------------------
-- Stratholme > Aurius' Reckoning - Will of the Martyr / Blood of the Martyr
--    Needs both halves of Stratholme: Malor (main gate) and Baron Rivendare (service gate).
--    The Baron kill also counts for Above and Beyond (The Argent Hold guide) if you have it.
-------------------------------------------------------------------------------
RXPGuides.RegisterGuide(GROUP, [[
#forever
#version 2
<< Horde
#subgroup Stratholme
#name Aurius' Reckoning - Will of the Martyr / Blood of the Martyr

step
    .goto Eastern Plaguelands,26.5,10.4
    >>Enter Stratholme by the main gate (the Scarlet side). Find |cRXP_FRIENDLY_Aurius|r in a chapel on that side and talk to him.
    >>|cRXP_WARN_Chain reward:|r |cff0070dd|Hitem:17044|h[Will of the Martyr]|h|r / |cff0070dd|Hitem:17045|h[Blood of the Martyr]|h|r
    >>|cRXP_WARN_This is a dungeon: go with a group.|r
    .accept 5122 >>Accept The Medallion of Faith
    .target Aurius
step
    >>Kill |cRXP_ENEMY_Malor the Zealous|r deep in the Scarlet Bastion and open |cRXP_PICK_Malor's Strongbox|r for the |cRXP_LOOT_Medallion of Faith|r
    .complete 5122,1
    .mob Malor the Zealous
step
    >>Bring the medallion back to |cRXP_FRIENDLY_Aurius|r
    .turnin 5122 >>Turn in The Medallion of Faith
    .accept 5125 >>Accept Aurius' Reckoning
    .target Aurius
step
    .goto Eastern Plaguelands,41.5,17.7
    >>Aurius goes after |cRXP_ENEMY_Baron Rivendare|r. Kill the Baron at the end of the undead side (service gate). Afterwards talk to the dying |cRXP_FRIENDLY_Aurius|r and pick |cff0070dd|Hitem:17044|h[Will of the Martyr]|h|r (neck) or |cff0070dd|Hitem:17045|h[Blood of the Martyr]|h|r (ring).
    .turnin 5125 >>Turn in Aurius' Reckoning
    .target Aurius
]])

-------------------------------------------------------------------------------
-- Stratholme > Ramstein - Royal Seal of Alexis
--    Nathanos Blightcaller's chain; Ramstein the Gorger is on Stratholme's undead side.
-------------------------------------------------------------------------------
RXPGuides.RegisterGuide(GROUP, [[
#forever
#version 2
<< Horde
#subgroup Stratholme
#name Ramstein - Royal Seal of Alexis

step
    .goto Eastern Plaguelands,22.2,63.5
    >>Talk to |cRXP_FRIENDLY_Nathanos Blightcaller|r
    >>|cRXP_WARN_Chain reward:|r |cff0070dd|Hitem:18022|h[Royal Seal of Alexis]|h|r
    .accept 6022 >>Accept To Kill With Purpose
    .target Nathanos Blightcaller
step
    .goto Eastern Plaguelands,52.9,57.6
    >>Travel to Corin's Crossing and kill the Scourge there for 7 |cRXP_LOOT_Living Rot|r within 10 minutes, then use the |cRXP_LOOT_Mortar and Pestle|r to grind it into |cRXP_LOOT_Coagulated Rot|r.
    .use 15454
    .complete 6022,1
    .mob Dark Caster
    .mob Gibbering Ghoul
    .mob Unseen Servant
step
    .goto Eastern Plaguelands,22.2,63.5
    >>Talk to |cRXP_FRIENDLY_Nathanos Blightcaller|r
    .turnin 6022 >>Turn in To Kill With Purpose
    .accept 6042 >>Accept Un-Life's Little Annoyances
    .target Nathanos Blightcaller
step
    >>Kill 20 |cRXP_ENEMY_Noxious Plaguebats|r and 10 |cRXP_ENEMY_Monstrous Plaguebats|r. They fly all over the Eastern Plaguelands.
    >>|cRXP_WARN_The quest data has no spawn points for them.|r
    .complete 6042,1
    .complete 6042,2
    .mob Noxious Plaguebat
    .mob Monstrous Plaguebat
step
    .goto Eastern Plaguelands,22.2,63.5
    >>Talk to |cRXP_FRIENDLY_Nathanos Blightcaller|r
    .turnin 6042 >>Turn in Un-Life's Little Annoyances
    .accept 6133 >>Accept The Ranger Lord's Behest
    .target Nathanos Blightcaller
step
    .goto Eastern Plaguelands,46.7,13.0
    >>Travel to the northern borders of the Eastern Plaguelands and recover the Quel'Thalas Registry. The item is somewhere in the Quel'Lithien lodge. You must also slay 8 Rangers, 8 Pathstriders, and 8 Woodsmen.
    >>Kill |cRXP_ENEMY_Pathstrider|r
    .complete 6133,1
    .mob Pathstrider
step
    .goto Eastern Plaguelands,45.7,13.2
    >>Kill |cRXP_ENEMY_Ranger|r
    .complete 6133,2
    .mob Ranger
step
    .goto Eastern Plaguelands,46.2,13.2
    >>Kill |cRXP_ENEMY_Woodsman|r
    .complete 6133,3
    .mob Woodsman
step
    .goto Eastern Plaguelands,45.3,12.7
    >>Get |cRXP_LOOT_Quel'Thalas Registry|r from |cRXP_PICK_Quel'Thalas Registry|r
    .complete 6133,4
step
    .goto Eastern Plaguelands,22.2,63.5
    >>Talk to |cRXP_FRIENDLY_Nathanos Blightcaller|r
    .turnin 6133 >>Turn in The Ranger Lord's Behest
    .accept 6135 >>Accept Duskwing, Oh How I Hate Thee...
    .target Nathanos Blightcaller
step
    .goto Eastern Plaguelands,26.1,59.0
    >>Find Duskwing and slay him. From the corpse, recover a Patch of Duskwing's Fur and return it to Nathanos Blightcaller. It is said that Duskwing roams the countryside to the north of Marris Stead.
    >>Get |cRXP_LOOT_Patch of Duskwing's Fur|r from |cRXP_ENEMY_Duskwing|r
    >>|cRXP_WARN_Duskwing is a level 60 ELITE.|r
    .complete 6135,1
    .mob Duskwing
step
    .goto Eastern Plaguelands,22.2,63.5
    >>Talk to |cRXP_FRIENDLY_Nathanos Blightcaller|r
    .turnin 6135 >>Turn in Duskwing, Oh How I Hate Thee...
    .accept 6136 >>Accept The Corpulent One
    .target Nathanos Blightcaller
step
    .goto Eastern Plaguelands,47.7,24.9
    >>Find Borelgore in the northern wastes of Eastern Plaguelands and destroy him. Return to Nathanos Blightcaller when the mission is complete.
    >>Kill |cRXP_ENEMY_Borelgore|r
    >>|cRXP_WARN_Borelgore is a level 61 ELITE.|r
    .complete 6136,1
    .mob Borelgore
step
    .goto Eastern Plaguelands,22.2,63.5
    >>Talk to |cRXP_FRIENDLY_Nathanos Blightcaller|r
    .turnin 6136 >>Turn in The Corpulent One
    .accept 6163 >>Accept Ramstein
    .target Nathanos Blightcaller
step
    .goto Eastern Plaguelands,41.5,17.7
    >>Travel to Stratholme and slay Ramstein the Gorger. Take his head as a souvenir for Nathanos.
    >>Get |cRXP_LOOT_Head of Ramstein the Gorger|r from |cRXP_ENEMY_Ramstein the Gorger|r inside Stratholme's undead side (service gate)
    >>|cRXP_WARN_Ramstein the Gorger is a level 61 ELITE. This is a dungeon: go with a group.|r
    .complete 6163,1
    .mob Ramstein the Gorger
step
    .goto Eastern Plaguelands,22.2,63.5
    >>Talk to |cRXP_FRIENDLY_Nathanos Blightcaller|r
    .turnin 6163 >>Turn in Ramstein
    .target Nathanos Blightcaller
]])

-------------------------------------------------------------------------------
-- Stratholme > The Active Agent - Seal of the Dawn
--    The Active Agent only unlocks after you turn in The Flesh Does Not Lie at Light's Hope,
--    so plan two visits (or leave Stratholme once in between).
-------------------------------------------------------------------------------
RXPGuides.RegisterGuide(GROUP, [[
#forever
#version 2
<< Horde
#subgroup Stratholme
#name The Active Agent - Seal of the Dawn

step
    .goto Eastern Plaguelands,71.7,49.9
    >>Talk to |cRXP_FRIENDLY_Betina Bigglezink|r at Light's Hope Chapel.
    >>|cRXP_WARN_Chain reward:|r |cff0070dd|Hitem:13209|h[Seal of the Dawn]|h|r
    .accept 5212 >>Accept The Flesh Does Not Lie
    .target Betina Bigglezink
step
    .goto Eastern Plaguelands,41.5,17.7
    >>Enter Stratholme by the service gate (the undead side). Kill |cRXP_ENEMY_Ravaged Cadavers|r, |cRXP_ENEMY_Mangled Cadavers|r, |cRXP_ENEMY_Plague Ghouls|r and |cRXP_ENEMY_Ghoul Raveners|r for 10 |cRXP_LOOT_Plagued Flesh Samples|r.
    >>|cRXP_WARN_This is a dungeon: go with a group.|r
    .complete 5212,1
    .mob Ravaged Cadaver
    .mob Mangled Cadaver
    .mob Plague Ghoul
    .mob Ghoul Ravener
step
    .goto Eastern Plaguelands,71.7,49.9
    >>Return to |cRXP_FRIENDLY_Betina Bigglezink|r
    .turnin 5212 >>Turn in The Flesh Does Not Lie
    .accept 5213 >>Accept The Active Agent
    .target Betina Bigglezink
step
    .goto Eastern Plaguelands,41.5,17.7
    >>Back in Stratholme's undead side, search the ziggurats for the |cRXP_LOOT_Scourge Data|r
    .complete 5213,1
step
    .goto Eastern Plaguelands,71.7,49.9
    >>Return to |cRXP_FRIENDLY_Betina Bigglezink|r and pick |cff0070dd|Hitem:13209|h[Seal of the Dawn]|h|r (trinket). The other choice is |cRXP_LOOT_|Hitem:19812|h[Rune of the Dawn]|h|r.
    .turnin 5213 >>Turn in The Active Agent
    .target Betina Bigglezink
]])

-------------------------------------------------------------------------------
-- Stratholme > The Argent Hold - Argent Defender / Argent Avenger
--    Two Stratholme visits: main gate (Archivist, Balnazzar),
--    then the service gate for Baron Rivendare once Above and Beyond is in your log.
-------------------------------------------------------------------------------
RXPGuides.RegisterGuide(GROUP, [[
#forever
#version 2
<< Horde
#subgroup Stratholme
#name The Argent Hold - Argent Defender / Argent Avenger

step
    .goto Eastern Plaguelands,71.6,50.1
    >>Talk to |cRXP_FRIENDLY_Duke Nicholas Zverenhoff|r at Light's Hope Chapel.
    >>|cRXP_WARN_Chain reward:|r |cff0070dd|Hitem:13243|h[Argent Defender]|h|r / |cff0070dd|Hitem:13246|h[Argent Avenger]|h|r
    .accept 5251 >>Accept The Archivist
    .target Duke Nicholas Zverenhoff
step
    .goto Eastern Plaguelands,26.5,10.4
    >>Enter Stratholme by the main gate (the Scarlet side). Kill |cRXP_ENEMY_Archivist Galford|r and set the |cRXP_PICK_Scarlet Archive|r on fire.
    >>|cRXP_WARN_This is a dungeon: go with a group.|r
    .complete 5251,1
    .complete 5251,2
    .mob Archivist Galford
step
    >>Kill |cRXP_ENEMY_Balnazzar|r at the end of the Scarlet side and loot the |cRXP_LOOT_Head of Balnazzar|r. Keep it: it starts the next quest.
    .collect 13250,1,5262
    .mob Balnazzar
step
    .goto Eastern Plaguelands,71.6,50.1
    >>Return to |cRXP_FRIENDLY_Duke Nicholas Zverenhoff|r. Turn in The Archivist first, then right-click the |cRXP_LOOT_Head of Balnazzar|r (the quest data says it needs The Archivist done) and hand that in too.
    .turnin 5251 >>Turn in The Archivist
    .use 13250
    .accept 5262 >>Accept The Truth Comes Crashing Down
    .turnin 5262 >>Turn in The Truth Comes Crashing Down
    .accept 5263 >>Accept Above and Beyond
    .target Duke Nicholas Zverenhoff
step
    .goto Eastern Plaguelands,41.5,17.7
    >>Enter Stratholme by the service gate (the undead side). Kill |cRXP_ENEMY_Baron Rivendare|r and loot his head.
    >>|cRXP_WARN_The same kill also counts for Aurius' Reckoning if you have it.|r
    .complete 5263,1
    .mob Baron Rivendare
step
    .goto Eastern Plaguelands,71.6,50.1
    >>Return to |cRXP_FRIENDLY_Duke Nicholas Zverenhoff|r
    .turnin 5263 >>Turn in Above and Beyond
    .accept 5264 >>Accept Lord Maxwell Tyrosus
    .target Duke Nicholas Zverenhoff
step
    .goto Eastern Plaguelands,71.9,48.4
    >>Talk to |cRXP_FRIENDLY_Lord Maxwell Tyrosus|r inside the chapel
    .turnin 5264 >>Turn in Lord Maxwell Tyrosus
    .accept 5265 >>Accept The Argent Hold
    .target Lord Maxwell Tyrosus
step
    .goto Eastern Plaguelands,72.0,48.4
    >>Open |cRXP_PICK_The Argent Hold|r next to him and pick your reward: |cff0070dd|Hitem:13243|h[Argent Defender]|h|r (shield), |cff0070dd|Hitem:13246|h[Argent Avenger]|h|r (one-hand sword) or |cff0070dd|Hitem:13249|h[Argent Crusader]|h|r (staff)
    .turnin 5265 >>Turn in The Argent Hold
]])

-------------------------------------------------------------------------------
-- Stratholme > [Paladin] A Thane's Gratitude - Hammer of the Fallen Thane
--    Paladin class quest (QuestieDB lists it for Alliance paladins only, but Horde paladins on
--    Forever get it too). Maleki the Pallid is on
--    Stratholme's undead side; the rest happens at the Undercroft in Eastern Plaguelands.
-------------------------------------------------------------------------------
RXPGuides.RegisterGuide(GROUP, [[
#forever
#version 2
<< Horde Paladin
#subgroup Stratholme
#name [Paladin] A Thane's Gratitude - Hammer of the Fallen Thane

step
    .goto Eastern Plaguelands,53.3,58.3
    >>Talk to |cRXP_FRIENDLY_Orthas|r.
    >>|cRXP_WARN_Chain reward:|r |cff0070dd|Hitem:227935|h[Hammer of the Fallen Thane]|h|r
    .accept 84330 >>Accept A Wee Bit O' Necromancy
    .target Orthas
step
    .goto Eastern Plaguelands,41.5,17.7
    >>Enter Stratholme by the service gate (the undead side). Kill |cRXP_ENEMY_Maleki the Pallid|r in his ziggurat and loot the |cRXP_LOOT_Necrotic Runestone|r.
    >>|cRXP_WARN_This is a dungeon: go with a group.|r
    .complete 84330,1
    .mob Maleki the Pallid
step
    .goto Eastern Plaguelands,23.1,73.5
    >>Find the |cRXP_FRIENDLY_Rotting Dwarf Corpse|r near the Undercroft in south-western Eastern Plaguelands
    .turnin 84330 >>Turn in A Wee Bit O' Necromancy
    .accept 84414 >>Accept Send Me On Me Way
    .target Rotting Dwarf Corpse
step
    .goto Eastern Plaguelands,23.1,73.5
    >>Watch |cRXP_FRIENDLY_Orthas|r move on, then turn the quest in at the |cRXP_PICK_Mysterious Chest|r on the same spot
    .turnin 84414 >>Turn in Send Me On Me Way
    .accept 84332 >>Accept A Thane's Gratitude
step
    .goto Eastern Plaguelands,23.1,73.5
    >>Take the |cff0070dd|Hitem:227935|h[Hammer of the Fallen Thane]|h|r from the |cRXP_PICK_Mysterious Chest|r
    .turnin 84332 >>Turn in A Thane's Gratitude
]])
