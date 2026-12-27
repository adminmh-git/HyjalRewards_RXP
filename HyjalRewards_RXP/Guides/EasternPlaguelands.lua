-- Quests > Eastern Plaguelands  (local build, test version, 0.7.0)
-- Quest IDs, NPCs and coordinates come from QuestieDB Forever, rewards from Wowhead Forever
-- and outof.games. Not played in game yet. Spots the data doesn't have are marked in the step text.
--
--   Hidden Treasures - Ring of Protection / Archlight Talisman / Magebane Scion
--   The Scarlet Oracle, Demetria - Sacred Protector
local _, ns = ...
if not ns.enabled then return end
local GROUP = ns.GROUP

-------------------------------------------------------------------------------
-- Eastern Plaguelands > Hidden Treasures - Ring of Protection / Archlight Talisman / Magebane Scion
--    The Darrowshire chain, from Pamela's Doll to Hidden Treasures.
-------------------------------------------------------------------------------
RXPGuides.RegisterGuide(GROUP, [[
#forever
#version 2
<< Horde
#subgroup Eastern Plaguelands
#name Hidden Treasures - Ring of Protection / Archlight Talisman / Magebane Scion

step
    .goto Eastern Plaguelands,31.1,78.0
    >>Talk to |cRXP_FRIENDLY_Pamela Redpath|r
    >>|cRXP_WARN_Chain reward:|r |cff0070dd|Hitem:15855|h[Ring of Protection]|h|r / |cff0070dd|Hitem:15856|h[Archlight Talisman]|h|r / |cff0070dd|Hitem:15857|h[Magebane Scion]|h|r
    .accept 5149 >>Accept Pamela's Doll
    .target Pamela Redpath
step
    .goto Eastern Plaguelands,33.1,79.6
    >>Search the ruined houses of Darrowshire for |cRXP_LOOT_Pamela's Doll's Head|r, |cRXP_LOOT_Left Side|r and |cRXP_LOOT_Right Side|r (around 32-34,77-80), then combine them into |cRXP_LOOT_Pamela's Doll|r
    .complete 5149,1
step
    .goto Eastern Plaguelands,31.1,78.0
    >>Talk to |cRXP_FRIENDLY_Pamela Redpath|r
    .turnin 5149 >>Turn in Pamela's Doll
    .accept 5152 >>Accept Auntie Marlene
    .target Pamela Redpath
step
    .goto Western Plaguelands,49.2,78.6
    >>Talk to |cRXP_FRIENDLY_Marlene Redpath|r
    >>Speak with Marlene, south of the Ruins of Andorhal.
    .turnin 5152 >>Turn in Auntie Marlene
    .accept 5153 >>Accept A Strange Historian
    .target Marlene Redpath
step
    .goto Western Plaguelands,49.7,76.8
    >>Bring Joseph's Wedding Ring to Chromie.
    >>Get |cRXP_LOOT_Joseph's Wedding Ring|r from |cRXP_PICK_Joseph Redpath's Monument|r
    .complete 5153,1
step
    .goto Western Plaguelands,39.5,66.8
    >>Talk to |cRXP_FRIENDLY_Chromie|r
    .turnin 5153 >>Turn in A Strange Historian
    .accept 5154 >>Accept The Annals of Darrowshire
    .target Chromie
step
    .goto Western Plaguelands,43.4,69.5
    >>Bring the Annals of Darrowshire to Chromie in Andorhal.
    >>Get |cRXP_LOOT_Annals of Darrowshire|r from |cRXP_PICK_Musty Tome|r
    .complete 5154,1
step
    .goto Western Plaguelands,39.5,66.8
    >>Talk to |cRXP_FRIENDLY_Chromie|r
    .turnin 5154 >>Turn in The Annals of Darrowshire
    .accept 5210 >>Accept Brother Carlin
    .target Chromie
step
    .goto Eastern Plaguelands,71.7,50.0
    >>Talk to |cRXP_FRIENDLY_Carlin Redpath|r
    >>Bring the Extended Annals of Darrowshire to Carlin Redpath in Eastern Plaguelands.
    .turnin 5210 >>Turn in Brother Carlin
    .accept 5168 >>Accept Heroes of Darrowshire
    .target Carlin Redpath
step
    .goto Western Plaguelands,42.5,19.0
    >>Bring Davil's Libram and Redpath's Shield to Carlin Redpath.
    >>Get |cRXP_LOOT_Davil's Libram|r from |cRXP_PICK_Davil's Libram|r
    .complete 5168,1
step
    .goto Western Plaguelands,63.8,57.2
    >>Get |cRXP_LOOT_Redpath's Shield|r from |cRXP_PICK_Redpath's Shield|r
    .complete 5168,2
step
    .goto Eastern Plaguelands,71.7,50.0
    >>Talk to |cRXP_FRIENDLY_Carlin Redpath|r
    .turnin 5168 >>Turn in Heroes of Darrowshire
    .accept 5181 >>Accept Villains of Darrowshire
    .target Carlin Redpath
step
    .goto Eastern Plaguelands,44.3,41.2
    >>Bring the Skull of Horgus and the Shattered Sword of Marduk to Carlin Redpath at Light's Hope Chapel.
    >>Get |cRXP_LOOT_Skull of Horgus|r from |cRXP_PICK_Horgus' Skull|r
    .complete 5181,1
step
    .goto Eastern Plaguelands,46.9,55.4
    >>Get |cRXP_LOOT_Shattered Sword of Marduk|r from |cRXP_PICK_Shattered Sword of Marduk|r
    .complete 5181,2
step
    .goto Eastern Plaguelands,71.7,50.0
    >>Talk to |cRXP_FRIENDLY_Carlin Redpath|r
    .turnin 5181 >>Turn in Villains of Darrowshire
    .accept 5206 >>Accept Marauders of Darrowshire
    .target Carlin Redpath
step
    .goto Eastern Plaguelands,66.6,43.1
    >>Kill |cRXP_ENEMY_Scourge Champions|r for |cRXP_LOOT_Fetid Skulls|r and use the |cRXP_LOOT_Mystic Crystal|r to find 5 |cRXP_LOOT_Resonating Skulls|r. Bring them and the crystal back to Carlin.
    >>|cRXP_WARN_Scourge Champions spawn all over the Eastern Plaguelands, roughly between 28,30 and 76,55.|r
    .use 13156
    .complete 5206,1
    .mob Scourge Champion
step
    .goto Eastern Plaguelands,71.7,50.0
    >>Talk to |cRXP_FRIENDLY_Carlin Redpath|r
    .turnin 5206 >>Turn in Marauders of Darrowshire
    .accept 5941 >>Accept Return to Chromie
    .target Carlin Redpath
step
    .goto Western Plaguelands,39.5,66.8
    >>Talk to |cRXP_FRIENDLY_Chromie|r
    >>Take the Bundle of Relics to Chromie in Andorhal.
    .turnin 5941 >>Turn in Return to Chromie
    .accept 5721 >>Accept The Battle of Darrowshire
    .target Chromie
step
    .goto Eastern Plaguelands,33.6,78.5
    >>Place the Relic Bundle at the Darrowshire town square. Prevent Davil Lightfire's death until the death of Horgus. Prevent Captain Redpath's death until Redpath the Corrupted appears. Defeat Redpath the Corrupted. Speak with the spirit of Joseph Redpath when he appears at the town square, then speak with Pamela at her home.
    >>|cRXP_FRIENDLY_Joseph Redpath|r
    .complete 5721,1
step
    .goto Eastern Plaguelands,31.1,78.0
    >>Talk to |cRXP_FRIENDLY_Pamela Redpath|r
    .turnin 5721 >>Turn in The Battle of Darrowshire
    .accept 5942 >>Accept Hidden Treasures
    .target Pamela Redpath
step
    .goto Eastern Plaguelands,30.9,77.8
    >>Click |cRXP_PICK_Joseph's Chest|r
    >>Bring Joseph's Key to Joseph's Chest.
    .turnin 5942 >>Turn in Hidden Treasures
]])

-------------------------------------------------------------------------------
-- Eastern Plaguelands > The Scarlet Oracle, Demetria - Sacred Protector
--    Nathanos Blightcaller's Horde chain, from To Kill With Purpose.
--    Every target in this chain is ELITE (Duskwing, Borelgore, Crimson Courier, Demetria).
-------------------------------------------------------------------------------
RXPGuides.RegisterGuide(GROUP, [[
#forever
#version 2
<< Horde
#subgroup Eastern Plaguelands
#name The Scarlet Oracle, Demetria - Sacred Protector

step
    .goto Eastern Plaguelands,22.2,63.5
    >>Talk to |cRXP_FRIENDLY_Nathanos Blightcaller|r
    >>|cRXP_WARN_Chain reward:|r |cff0070dd|Hitem:16998|h[Sacred Protector]|h|r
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
    .target Nathanos Blightcaller
step
    .goto Eastern Plaguelands,22.2,63.5
    >>Talk to |cRXP_FRIENDLY_Nathanos Blightcaller|r
    .accept 6135 >>Accept Duskwing, Oh How I Hate Thee...
    .accept 6136 >>Accept The Corpulent One
    .target Nathanos Blightcaller
step
    .goto Eastern Plaguelands,26.1,59.0
    >>Kill |cRXP_ENEMY_Duskwing|r and loot the |cRXP_LOOT_Patch of Duskwing's Fur|r. He roams the countryside north of the Marris Stead.
    >>|cRXP_WARN_Duskwing is a level 60 ELITE.|r
    .complete 6135,1
    .mob Duskwing
step
    .goto Eastern Plaguelands,47.7,24.9
    >>Kill |cRXP_ENEMY_Borelgore|r in the northern wastes
    >>|cRXP_WARN_Borelgore is a level 61 ELITE.|r
    .complete 6136,1
    .mob Borelgore
step
    .goto Eastern Plaguelands,22.2,63.5
    >>Return to |cRXP_FRIENDLY_Nathanos Blightcaller|r
    >>|cRXP_WARN_Rewards: |r|cff1eff00|Hitem:16994|h[Duskwing Gloves]|h|r|cRXP_WARN_ or |r|cff1eff00|Hitem:16995|h[Duskwing Mantle]|h|r|cRXP_WARN_ (leather); |r|cRXP_LOOT_|Hitem:17002|h[Ichor Spitter]|h|r|cRXP_WARN_, |r|cff1eff00|Hitem:17003|h[Skullstone Hammer]|h|r|cRXP_WARN_ or |r|cff1eff00|Hitem:17004|h[Sarah's Guide]|h|r|cRXP_WARN_.|r
    .turnin 6135 >>Turn in Duskwing, Oh How I Hate Thee...
    .turnin 6136 >>Turn in The Corpulent One
    .accept 6144 >>Accept The Call to Command
    .target Nathanos Blightcaller
step
    .goto Undercity,56.2,92.2
    >>Go to the Royal Quarter in the Undercity and talk to |cRXP_FRIENDLY_Varimathras|r
    .turnin 6144 >>Turn in The Call to Command
    .accept 6145 >>Accept The Crimson Courier
    .target Varimathras
step
    .goto Eastern Plaguelands,51.4,30.6
    >>Kill the |cRXP_ENEMY_Crimson Courier|r and loot |cRXP_LOOT_The Grand Crusader's Command|r
    >>|cRXP_WARN_The Crimson Courier is a level 60 ELITE.|r
    .complete 6145,1
    .mob Crimson Courier
step
    .goto Eastern Plaguelands,22.2,63.5
    >>Return to |cRXP_FRIENDLY_Nathanos Blightcaller|r
    .turnin 6145 >>Turn in The Crimson Courier
    .accept 6146 >>Accept Nathanos' Ruse
    .target Nathanos Blightcaller
step
    .goto Eastern Plaguelands,75.2,71.2
    >>Open |cRXP_LOOT_Nathanos' Chest|r. At Tyr's Hand, eat the |cRXP_LOOT_Rotten Apple|r to look like a Scarlet Crusader, then bring the command to |cRXP_FRIENDLY_Crusader Lord Valdelmar|r.
    >>|cRXP_WARN_Don't attack anything while disguised.|r
    .use 15876
    .use 15875
    .turnin 6146 >>Turn in Nathanos' Ruse
    .accept 6147 >>Accept Return to Nathanos
    .target Crusader Lord Valdelmar
step
    .goto Eastern Plaguelands,22.2,63.5
    >>Return to |cRXP_FRIENDLY_Nathanos Blightcaller|r
    .turnin 6147 >>Turn in Return to Nathanos
    .accept 6148 >>Accept The Scarlet Oracle, Demetria
    .target Nathanos Blightcaller
step
    .goto Eastern Plaguelands,63.3,67.2
    >>Find |cRXP_ENEMY_Demetria|r and her entourage on the road between Tyr's Hand and Stratholme and kill her
    >>|cRXP_WARN_Demetria is a level 61 ELITE with escorts. Bring a group.|r
    .complete 6148,1
    .mob Demetria
step
    .goto Eastern Plaguelands,22.2,63.5
    >>Return to |cRXP_FRIENDLY_Nathanos Blightcaller|r and pick |cff0070dd|Hitem:16998|h[Sacred Protector]|h|r (shield). The other choices are |cff0070dd|Hitem:16996|h[Gorewood Bow]|h|r and |cRXP_LOOT_|Hitem:16997|h[Stormrager]|h|r.
    .turnin 6148 >>Turn in The Scarlet Oracle, Demetria
    .target Nathanos Blightcaller
]])
