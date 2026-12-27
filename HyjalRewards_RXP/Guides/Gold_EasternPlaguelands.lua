-- Gold 60 > Eastern Plaguelands  (local build, test version, 0.8.0)
-- Gold routes for level 60 Horde characters: paying quests of the zone in walking order.
-- Quest gold: warcraftdb (Forever build 1.60.1, after the Nov 10 gold hotfix). Sell prices: Forever client
-- ItemSparse. NPCs, spawns and chains: QuestieDB Forever 1.1.4. Not played in game yet.
--
--   Eastern Plaguelands - route: 30 quests, about 58g 45s
local _, ns = ...
if not ns.enabled then return end
local GROUP = ns.GOLD

-------------------------------------------------------------------------------
-- Eastern Plaguelands - route
-------------------------------------------------------------------------------
RXPGuides.RegisterGuide(GROUP, [[
#forever
#version 1
<< Horde
#subgroup Eastern Plaguelands
#name Eastern Plaguelands - route (~58g)

step
    .goto Eastern Plaguelands,69.9,53.7
    >>|cRXP_WARN_Gold route: 30 quests, about 58g 45s (39g 83s quest gold + 18g 61s from selling rewards). Light's Hope Chapel is the hub. Some chains start in Western Plaguelands or Undercity.|r
    >>Talk to |cRXP_FRIENDLY_Caretaker Alen|r
    .accept 6021 >>Accept Zaeldarr the Outcast
    .target Caretaker Alen
step
    .goto Eastern Plaguelands,22.9,73.0
    >>Click |cRXP_PICK_Torn Scroll|r
    .accept 6024 >>Accept Hameya's Plea
step
    .goto Eastern Plaguelands,22.2,63.5
    >>Talk to |cRXP_FRIENDLY_Nathanos Blightcaller|r
    .accept 6022 >>Accept To Kill With Purpose
    .accept 6042 >>Accept Un-Life's Little Annoyances
    .accept 6133 >>Accept The Ranger Lord's Behest
    .target Nathanos Blightcaller
step
    .goto Eastern Plaguelands,5.2,35.6
    >>Talk to |cRXP_FRIENDLY_Tirion Fordring|r
    .accept 5543 >>Accept Blood Tinged Skies
    .accept 5544 >>Accept Carrion Grubbage
    .accept 5542 >>Accept Demon Dogs
    .target Tirion Fordring
step
    .goto Eastern Plaguelands,17.4,56.4
    >>Slay 20 Plaguehound Runts, 5 Plaguehounds and 5 Frenzied Plaguehounds. Return to Tirion Fordring when the task is complete.
    >>Kill |cRXP_ENEMY_Plaguehound Runt|r
    >>|cRXP_WARN_Spawns spread between roughly 3,35 and 62,75.|r
    .complete 5542,1
    .mob Plaguehound Runt
step
    .goto Eastern Plaguelands,14.7,62.9
    >>Slay 30 Plaguebats and return to Tirion Fordring.
    >>Kill |cRXP_ENEMY_Plaguebat|r
    >>|cRXP_WARN_Spawns spread between roughly 10,52 and 64,80.|r
    .complete 5543,1
    .mob Plaguebat
step
    .goto Eastern Plaguelands,47.2,48.1
    >>Kill |cRXP_ENEMY_Plaguehound|r
    >>|cRXP_WARN_Spawns spread between roughly 40,44 and 70,61.|r
    .complete 5542,2
    .mob Plaguehound
step
    .goto Eastern Plaguelands,48.1,46.9
    >>Seek out the Carrion Grubs and Devourers of the region. Slay them and harvest their meat. Return to Tirion Fordring when you have gathered 15 Slabs of Carrion Worm Meat.
    >>Get |cRXP_LOOT_Slab of Carrion Worm Meat|r from |cRXP_ENEMY_Carrion Grub|r, |cRXP_ENEMY_Carrion Devourer|r, |cRXP_ENEMY_Random Worm|r
    >>|cRXP_WARN_Spawns spread between roughly 3,34 and 70,82.|r
    .complete 5544,1
    .mob Carrion Grub
    .mob Carrion Devourer
    .mob Random Worm
step
    .goto Eastern Plaguelands,58.3,50.2
    >>Slay 20 Noxious Plaguebats and 10 Monstrous Plaguebats. Return to Nathanos Blightcaller when you are finished.
    >>Kill |cRXP_ENEMY_Noxious Plaguebat|r
    >>|cRXP_WARN_Spawns spread between roughly 38,41 and 71,61.|r
    .complete 6042,1
    .mob Noxious Plaguebat
step
    .goto Eastern Plaguelands,62.0,11.1
    >>Kill Infiltrator Hameya. Use his key on the Mound of Dirt behind the Undercroft.
    >>Get |cRXP_LOOT_Hameya's Key|r from |cRXP_ENEMY_Infiltrator Hameya|r
    .complete 6024,1
    .mob Infiltrator Hameya
step
    .goto Eastern Plaguelands,46.9,13.2
    >>Kill |cRXP_ENEMY_Woodsman|r
    .complete 6133,3
    .mob Woodsman
step
    .goto Eastern Plaguelands,46.7,13.2
    >>Travel to the northern borders of the Eastern Plaguelands and recover the Quel'Thalas Registry. The item is somewhere in the Quel'Lithien lodge. You must also slay 8 Rangers, 8 Pathstriders, and 8 Woodsmen.
    >>Kill |cRXP_ENEMY_Pathstrider|r
    .complete 6133,1
    .mob Pathstrider
step
    .goto Eastern Plaguelands,45.3,12.7
    >>Get |cRXP_LOOT_Quel'Thalas Registry|r from |cRXP_PICK_Quel'Thalas Registry|r
    .complete 6133,4
step
    .goto Eastern Plaguelands,44.7,12.6
    >>Kill |cRXP_ENEMY_Ranger|r
    .complete 6133,2
    .mob Ranger
step
    .goto Eastern Plaguelands,44.5,28.3
    >>Kill |cRXP_ENEMY_Frenzied Plaguehound|r
    >>|cRXP_WARN_Spawns spread between roughly 16,14 and 63,40.|r
    .complete 5542,3
    .mob Frenzied Plaguehound
step
    .goto Eastern Plaguelands,44.8,31.0
    >>Kill |cRXP_ENEMY_Monstrous Plaguebat|r
    >>|cRXP_WARN_Spawns spread between roughly 15,14 and 66,42.|r
    .complete 6042,2
    .mob Monstrous Plaguebat
step
    .goto Eastern Plaguelands,5.2,35.6
    >>Talk to |cRXP_FRIENDLY_Tirion Fordring|r
    .turnin 5544 >>Turn in Carrion Grubbage
    >>|cRXP_WARN_Reward: |r1g 45s gold
    .turnin 5543 >>Turn in Blood Tinged Skies
    >>|cRXP_WARN_Reward: |r1g 45s gold
    .turnin 5542 >>Turn in Demon Dogs
    >>|cRXP_WARN_Reward: |r1g 45s gold
    .accept 5742 >>Accept Redemption
    .target Tirion Fordring
step
    .goto Eastern Plaguelands,5.2,35.6
    >>Listen to what Tirion Fordring has to say.
    >>|cRXP_FRIENDLY_Tirion Fordring|r
    .complete 5742,1
step
    .goto Eastern Plaguelands,5.2,35.6
    >>Talk to |cRXP_FRIENDLY_Tirion Fordring|r
    .turnin 5742 >>Turn in Redemption
    .accept 5781 >>Accept Of Forgotten Memories
    .target Tirion Fordring
step
    .goto Eastern Plaguelands,23.9,74.2
    >>Travel to the Undercroft - at the southernmost section of the Eastern Plaguelands - and recover Taelan's Hammer. Return to Tirion Fordring upon completion of your objective.
    >>Get |cRXP_LOOT_Taelan's Hammer|r from |cRXP_ENEMY_Mercutio Filthgorger|r
    .complete 5781,1
    .mob Mercutio Filthgorger
step
    .goto Eastern Plaguelands,23.6,73.8
    >>Click |cRXP_PICK_Mound of Dirt|r
    .turnin 6024 >>Turn in Hameya's Plea
    >>|cRXP_WARN_Reward: |r90s gold|cRXP_WARN_ + |rpick |cff1eff00|Hitem:15814|h[Hameya's Slayer]|h|r (sells 4g 19s)|cRXP_WARN_  = about 5g 9s|r
step
    .goto Eastern Plaguelands,23.1,72.6
    >>Bring Zaeldarr's Head to Caretaker Alen at Light's Hope Chapel.
    >>Get |cRXP_LOOT_Zaeldarr's Head|r from |cRXP_ENEMY_Zaeldarr the Outcast|r
    .complete 6021,1
    .mob Zaeldarr the Outcast
step
    .goto Eastern Plaguelands,5.2,35.6
    >>Talk to |cRXP_FRIENDLY_Tirion Fordring|r
    .turnin 5781 >>Turn in Of Forgotten Memories
    >>|cRXP_WARN_Reward: |r1g 57s gold
    .accept 5845 >>Accept Of Lost Honor
    .target Tirion Fordring
step
    .goto Eastern Plaguelands,22.2,63.5
    >>Talk to |cRXP_FRIENDLY_Nathanos Blightcaller|r
    .turnin 6042 >>Turn in Un-Life's Little Annoyances
    >>|cRXP_WARN_Reward: |r2g 11s gold
    .turnin 6133 >>Turn in The Ranger Lord's Behest
    >>|cRXP_WARN_Reward: |r2g 43s gold
    .target Nathanos Blightcaller
step
    .goto Eastern Plaguelands,31.1,78.0
    >>Talk to |cRXP_FRIENDLY_Pamela Redpath|r
    .accept 5149 >>Accept Pamela's Doll
    .target Pamela Redpath
step
    >>Find Pamela's doll.
    >>Get |cRXP_LOOT_Pamela's Doll|r
    >>|cRXP_WARN_The quest data has no spawn points for this.|r
    .complete 5149,1
step
    .goto Eastern Plaguelands,31.1,78.0
    >>Talk to |cRXP_FRIENDLY_Pamela Redpath|r
    .turnin 5149 >>Turn in Pamela's Doll
    .accept 5152 >>Accept Auntie Marlene
    .target Pamela Redpath
step
    .goto Eastern Plaguelands,71.7,50.0
    >>Talk to |cRXP_FRIENDLY_Carlin Redpath|r
    .accept 5211 >>Accept Defenders of Darrowshire
    .target Carlin Redpath
step
    .goto Eastern Plaguelands,70.9,48.4
    >>Talk to |cRXP_FRIENDLY_Smokey LaRue|r
    .accept 6026 >>Accept That's Asking A Lot
    .target Smokey LaRue
step
    >>Smokey LaRue wants you to get 2 Thorium Bars, 1 Golden Rod, 8 Hi-Explosive Bombs, and 8 Unstable Triggers. You will have to find a blacksmith and an engineer for these items.
    >>Get |cRXP_LOOT_Thorium Bar|r
    >>|cRXP_WARN_The quest data has no spawn points for this.|r
    .complete 6026,1
    >>Get |cRXP_LOOT_Golden Rod|r
    >>|cRXP_WARN_The quest data has no spawn points for this.|r
    .complete 6026,2
    >>Get |cRXP_LOOT_Hi-Explosive Bomb|r
    >>|cRXP_WARN_The quest data has no spawn points for this.|r
    .complete 6026,3
    >>Get |cRXP_LOOT_Unstable Trigger|r
    >>|cRXP_WARN_The quest data has no spawn points for this.|r
    .complete 6026,4
step
    .goto Eastern Plaguelands,70.9,48.4
    >>Talk to |cRXP_FRIENDLY_Smokey LaRue|r
    .turnin 6026 >>Turn in That's Asking A Lot
    >>|cRXP_WARN_Reward: |r2g 50s gold
    .accept 6041 >>Accept When Smokey Sings, I Get Violent
    .target Smokey LaRue
step
    .goto Eastern Plaguelands,62.5,26.8
    >>Travel to Northdale, in the northeastern region of the Eastern Plaguelands, and recover the Symbol of Lost Honor. Return to Tirion Fordring upon completion of your objective.
    >>Get |cRXP_LOOT_Symbol of Lost Honor|r from |cRXP_PICK_Symbol of Lost Honor|r
    .complete 5845,1
step
    .goto Eastern Plaguelands,26.3,24.4
    >>Free 15 Darrowshire Spirits and return to Carlin Redpath.
    >>|cRXP_FRIENDLY_Darrowshire Spirit|r
    >>|cRXP_WARN_Spawns spread between roughly 11,13 and 74,62.|r
    .complete 5211,1
step
    .goto Eastern Plaguelands,24.7,17.9
    >>Travel to Plaguewood, northwest of Light's Hope. Destroy 8 Scourge Structures by using Smokey's Special Compound at the Mark of Detonation planted inside each building. Smokey has had the Ziggurats and Slaughterhouses marked. Once you plant the bomb, leave the building and marvel at your handiwork. By the way, Smokey's Special Compound is rather... unstable.
    >>Scourge Structures Destroyed: |cRXP_ENEMY_Scourge Structure|r
    >>|cRXP_WARN_Spawns spread between roughly 19,13 and 37,31.|r
    .complete 6041,1
    .mob Scourge Structure
step
    .goto Eastern Plaguelands,5.2,35.6
    >>Talk to |cRXP_FRIENDLY_Tirion Fordring|r
    .turnin 5845 >>Turn in Of Lost Honor
    >>|cRXP_WARN_Reward: |r1g 70s gold
    .accept 5846 >>Accept Of Love and Family
    .target Tirion Fordring
step
    >>Travel to Corin's Crossing to the east and slaughter the Scourge that inhabit the town. Collect 7 pieces of Living Rot in under 10 minutes. Use the Mortar and Pestle to grind the Living Rot into Coagulated Rot.
    >>Get |cRXP_LOOT_Coagulated Rot|r
    >>|cRXP_WARN_The quest data has no spawn points for this.|r
    .complete 6022,1
step
    .goto Eastern Plaguelands,22.2,63.5
    >>Talk to |cRXP_FRIENDLY_Nathanos Blightcaller|r
    .turnin 6022 >>Turn in To Kill With Purpose
    >>|cRXP_WARN_Reward: |r2g 11s gold
    .accept 6136 >>Accept The Corpulent One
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
    .goto Eastern Plaguelands,47.7,24.9
    >>Find Borelgore in the northern wastes of Eastern Plaguelands and destroy him. Return to Nathanos Blightcaller when the mission is complete.
    >>Kill |cRXP_ENEMY_Borelgore|r
    >>|cRXP_WARN_Borelgore is a level 61 ELITE.|r
    .complete 6136,1
    .mob Borelgore
step
    .goto Eastern Plaguelands,22.2,63.5
    >>Talk to |cRXP_FRIENDLY_Nathanos Blightcaller|r
    .turnin 6135 >>Turn in Duskwing, Oh How I Hate Thee...
    >>|cRXP_WARN_Reward: |r90s gold|cRXP_WARN_ + |rpick |cff1eff00|Hitem:16995|h[Duskwing Mantle]|h|r (sells 1g 48s)|cRXP_WARN_  = about 2g 38s|r
    .turnin 6136 >>Turn in The Corpulent One
    >>|cRXP_WARN_Reward: |r90s gold|cRXP_WARN_ + |rpick |cff1eff00|Hitem:17004|h[Sarah's Guide]|h|r (sells 5g 64s)|cRXP_WARN_  = about 6g 54s|r
    .accept 6144 >>Accept The Call to Command
    .target Nathanos Blightcaller
step
    .goto Western Plaguelands,65.8,75.4
    >>Talk to |cRXP_FRIENDLY_Artist Renfray|r
    >>Travel to island of Caer Darrow, in the south-central region of the Plaguelands, and look for any clues as to the whereabouts of the painting.
    .turnin 5846 >>Turn in Of Love and Family
    >>|cRXP_WARN_Reward: |r1g 70s gold
    .target Artist Renfray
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
    >>|cRXP_WARN_Reward: |r1g 8s gold
    .accept 5154 >>Accept The Annals of Darrowshire
    .target Chromie
step
    .goto Western Plaguelands,43.6,70.0
    >>Bring the Annals of Darrowshire to Chromie in Andorhal.
    >>Get |cRXP_LOOT_Annals of Darrowshire|r from |cRXP_PICK_Musty Tome|r
    .complete 5154,1
step
    .goto Western Plaguelands,39.5,66.8
    >>Talk to |cRXP_FRIENDLY_Chromie|r
    .turnin 5154 >>Turn in The Annals of Darrowshire
    >>|cRXP_WARN_Reward: |r1g 45s gold
    .accept 5210 >>Accept Brother Carlin
    .target Chromie
step
    .goto Undercity,56.2,92.2
    >>Talk to |cRXP_FRIENDLY_Varimathras|r
    >>Travel to the Undercity and speak with Varimathras.
    .turnin 6144 >>Turn in The Call to Command
    .accept 6145 >>Accept The Crimson Courier
    .target Varimathras
step
    .goto Eastern Plaguelands,71.7,50.0
    >>Talk to |cRXP_FRIENDLY_Carlin Redpath|r
    .turnin 5211 >>Turn in Defenders of Darrowshire
    >>|cRXP_WARN_Reward: |r1g 34s gold
    >>Bring the Extended Annals of Darrowshire to Carlin Redpath in Eastern Plaguelands.
    .turnin 5210 >>Turn in Brother Carlin
    .accept 5181 >>Accept Villains of Darrowshire
    .accept 5168 >>Accept Heroes of Darrowshire
    .target Carlin Redpath
step
    .goto Eastern Plaguelands,70.9,48.4
    >>Talk to |cRXP_FRIENDLY_Smokey LaRue|r
    .turnin 6041 >>Turn in When Smokey Sings, I Get Violent
    >>|cRXP_WARN_Reward: |r2g 65s gold|cRXP_WARN_ + |r|cffffffff|Hitem:5951|h[Moist Towelette]|h|r (sells 0)|cRXP_WARN_ + |rpick |cff1eff00|Hitem:16993|h[Smokey's Fireshooter]|h|r (sells 3g 9s)|cRXP_WARN_  = about 5g 78s|r
    .target Smokey LaRue
step
    .goto Eastern Plaguelands,51.4,30.6
    >>Return to Eastern Plaguelands and track down the Crimson Courier. Kill the Courier and recover the Grand Crusader's Command. Take the command to Nathanos Blightcaller for further instruction.
    >>Get |cRXP_LOOT_The Grand Crusader's Command|r from |cRXP_ENEMY_Crimson Courier|r
    >>|cRXP_WARN_Crimson Courier is a level 60 ELITE.|r
    .complete 6145,1
    .mob Crimson Courier
step
    .goto Eastern Plaguelands,44.3,41.2
    >>Bring the Skull of Horgus and the Shattered Sword of Marduk to Carlin Redpath at Light's Hope Chapel.
    >>Get |cRXP_LOOT_Skull of Horgus|r from |cRXP_PICK_Horgus' Skull|r
    .complete 5181,1
step
    .goto Eastern Plaguelands,22.2,63.5
    >>Talk to |cRXP_FRIENDLY_Nathanos Blightcaller|r
    .turnin 6145 >>Turn in The Crimson Courier
    >>|cRXP_WARN_Reward: |r1g 98s gold
    .accept 6146 >>Accept Nathanos' Ruse
    .target Nathanos Blightcaller
step
    >>Travel to Tyr's Hand, southeast of the Marris Stead. Once there, take a bite of the Rotten Apple. While under the guise of the Scarlet Crusade, deliver the Grand Crusader's Command to Crusader Lord Valdelmar.
    >>Get |cRXP_LOOT_The Grand Crusader's Command|r
    >>|cRXP_WARN_The quest data has no spawn points for this.|r
    .complete 6146,1
step
    .goto Eastern Plaguelands,75.2,71.2
    >>Talk to |cRXP_FRIENDLY_Crusader Lord Valdelmar|r
    .turnin 6146 >>Turn in Nathanos' Ruse
    >>|cRXP_WARN_Reward: |r1g 98s gold
    .accept 6147 >>Accept Return to Nathanos
    .target Crusader Lord Valdelmar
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
    .goto Eastern Plaguelands,22.2,63.5
    >>Talk to |cRXP_FRIENDLY_Nathanos Blightcaller|r
    >>Return to Nathanos Blightcaller with the new information.
    .turnin 6147 >>Turn in Return to Nathanos
    .accept 6148 >>Accept The Scarlet Oracle, Demetria
    .target Nathanos Blightcaller
step
    .goto Eastern Plaguelands,46.9,55.4
    >>Get |cRXP_LOOT_Shattered Sword of Marduk|r from |cRXP_PICK_Shattered Sword of Marduk|r
    .complete 5181,2
step
    .goto Eastern Plaguelands,71.7,50.0
    >>Talk to |cRXP_FRIENDLY_Carlin Redpath|r
    .turnin 5181 >>Turn in Villains of Darrowshire
    >>|cRXP_WARN_Reward: |r1g 57s gold
    .turnin 5168 >>Turn in Heroes of Darrowshire
    >>|cRXP_WARN_Reward: |r1g 45s gold
    .accept 5206 >>Accept Marauders of Darrowshire
    .target Carlin Redpath
step
    >>Bring 5 Resonating Skulls and the Mystic Crystal to Carlin Redpath in Eastern Plaguelands.
    >>Get |cRXP_LOOT_Resonating Skull|r
    >>|cRXP_WARN_The quest data has no spawn points for this.|r
    .complete 5206,1
step
    .goto Eastern Plaguelands,71.7,50.0
    >>Talk to |cRXP_FRIENDLY_Carlin Redpath|r
    .turnin 5206 >>Turn in Marauders of Darrowshire
    >>|cRXP_WARN_Reward: |r1g 98s gold
    .target Carlin Redpath
step
    .goto Eastern Plaguelands,69.9,53.7
    >>Talk to |cRXP_FRIENDLY_Caretaker Alen|r
    .turnin 6021 >>Turn in Zaeldarr the Outcast
    >>|cRXP_WARN_Reward: |r1g 33s gold
    .target Caretaker Alen
step
    .goto Eastern Plaguelands,63.3,67.2
    >>The Scarlet Crusade is on the move. Somewhere along the road from Tyr's Hand to Stratholme you will find the Oracle, Demetria, and her entourage. Hunt her down and slay her. Return to Nathanos Blightcaller should you succeed.
    >>Kill |cRXP_ENEMY_Demetria|r
    >>|cRXP_WARN_Demetria is a level 61 ELITE.|r
    .complete 6148,1
    .mob Demetria
step
    .goto Eastern Plaguelands,22.2,63.5
    >>Talk to |cRXP_FRIENDLY_Nathanos Blightcaller|r
    .turnin 6148 >>Turn in The Scarlet Oracle, Demetria
    >>|cRXP_WARN_Reward: |r1g 80s gold|cRXP_WARN_ + |rpick |cff0070dd|Hitem:16997|h[Stormrager]|h|r (sells 4g 16s)|cRXP_WARN_  = about 5g 96s|r
    .target Nathanos Blightcaller
]])
