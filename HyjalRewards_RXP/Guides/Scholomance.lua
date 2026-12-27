-- Quests > Scholomance  (local build, test version, 0.7.0)
-- Quest IDs, NPCs and coordinates come from QuestieDB Forever, rewards from Wowhead Forever
-- and outof.games. Not played in game yet. Spots the data doesn't have are marked in the step text.
--
--   The Lich, Ras Frostwhisper - Warblade / Crown of Caer Darrow
local _, ns = ...
if not ns.enabled then return end
local GROUP = ns.GROUP

-------------------------------------------------------------------------------
-- Scholomance > The Lich, Ras Frostwhisper - Warblade / Crown of Caer Darrow
--    Eva Sarkhoff and Magistrate Marduke at Caer Darrow, including Kirtonos the Herald.
-------------------------------------------------------------------------------
RXPGuides.RegisterGuide(GROUP, [[
#forever
#version 2
<< Horde
#subgroup Scholomance
#name The Lich, Ras Frostwhisper - Warblade / Crown of Caer Darrow

step
    .goto Western Plaguelands,70.2,73.7
    >>Talk to |cRXP_FRIENDLY_Eva Sarkhoff|r
    >>|cRXP_WARN_Chain reward:|r |cff0070dd|Hitem:13982|h[Warblade of Caer Darrow]|h|r / |cff0070dd|Hitem:13986|h[Crown of Caer Darrow]|h|r
    >>|cRXP_WARN_You need a Skeleton Key (or someone in the group with one) to open the Scholomance door.|r
    .accept 5382 >>Accept Doctor Theolen Krastinov, the Butcher
    .target Eva Sarkhoff
step
    .goto Western Plaguelands,69.7,73.2
    >>Find Doctor Theolen Krastinov inside the Scholomance. Destroy him, then burn the Remains of Eva Sarkhoff and the Remains of Lucien Sarkhoff. Return to Eva Sarkhoff when the task is complete.
    >>Kill |cRXP_ENEMY_Doctor Theolen Krastinov|r inside Scholomance
    >>|cRXP_WARN_Doctor Theolen Krastinov is a level 60 ELITE. This is a dungeon: go with a group.|r
    .complete 5382,1
    .mob Doctor Theolen Krastinov
    >>Remains of Eva Sarkhoff Burned: |cRXP_PICK_Remains of Eva Sarkhoff|r inside Scholomance
    >>|cRXP_WARN_This is a dungeon: go with a group.|r
    .complete 5382,2
    >>Remains of Lucien Sarkhoff Burned: |cRXP_PICK_Remains of Lucien Sarkhoff|r inside Scholomance
    >>|cRXP_WARN_This is a dungeon: go with a group.|r
    .complete 5382,3
step
    .goto Western Plaguelands,70.2,73.7
    >>Talk to |cRXP_FRIENDLY_Eva Sarkhoff|r
    .turnin 5382 >>Turn in Doctor Theolen Krastinov, the Butcher
    .accept 5515 >>Accept Krastinov's Bag of Horrors
    .target Eva Sarkhoff
step
    .goto Western Plaguelands,69.7,73.2
    >>Locate Jandice Barov in the Scholomance and destroy her. From her corpse recover Krastinov's Bag of Horrors. Return the bag to Eva Sarkhoff.
    >>Get |cRXP_LOOT_Krastinov's Bag of Horrors|r from |cRXP_ENEMY_Jandice Barov|r inside Scholomance
    >>|cRXP_WARN_Jandice Barov is a level 61 ELITE. This is a dungeon: go with a group.|r
    .complete 5515,1
    .mob Jandice Barov
step
    .goto Western Plaguelands,70.2,73.7
    >>Talk to |cRXP_FRIENDLY_Eva Sarkhoff|r
    .turnin 5515 >>Turn in Krastinov's Bag of Horrors
    .accept 5384 >>Accept Kirtonos the Herald
    .target Eva Sarkhoff
step
    .goto Western Plaguelands,69.7,73.2
    >>Return to the Scholomance with the Blood of Innocents. Find the porch and place the Blood of Innocents in the brazier. Kirtonos will come to feast upon your soul. Fight valiantly, do not give an inch! Destroy Kirtonos and return to Eva Sarkhoff.
    >>Kill |cRXP_ENEMY_Kirtonos the Herald|r inside Scholomance
    >>|cRXP_WARN_Kirtonos the Herald is a level 60 ELITE. This is a dungeon: go with a group.|r
    .complete 5384,1
    .mob Kirtonos the Herald
step
    .goto Western Plaguelands,70.2,73.7
    >>Talk to |cRXP_FRIENDLY_Eva Sarkhoff|r
    .turnin 5384 >>Turn in Kirtonos the Herald
    .target Eva Sarkhoff
step
    .goto Western Plaguelands,70.6,74.1
    >>Talk to |cRXP_FRIENDLY_Magistrate Marduke|r
    .accept 5461 >>Accept The Human, Ras Frostwhisper
    .target Magistrate Marduke
step
    .goto Arathi Highlands,20.8,65.8
    >>Travel to the Arathi Highlands, to the ruins of Stromgarde. Search Stromgarde for a Keepsake of Remembrance. If you find such an item, return with it to Magistrate Marduke.
    >>Get |cRXP_LOOT_Keepsake of Remembrance|r from |cRXP_PICK_Keepsake of Remembrance|r
    >>|cRXP_WARN_Spawns spread between roughly 17,62 and 29,69.|r
    .complete 5461,1
step
    .goto Western Plaguelands,70.6,74.1
    >>Talk to |cRXP_FRIENDLY_Magistrate Marduke|r
    .turnin 5461 >>Turn in The Human, Ras Frostwhisper
    .accept 5462 >>Accept The Dying, Ras Frostwhisper
    .target Magistrate Marduke
step
    .goto Eastern Plaguelands,71.9,48.3
    >>Talk to |cRXP_FRIENDLY_Leonid Barthalomew the Revered|r
    >>Travel to Light's Hope in Eastern Plaguelands and seek out Leonid Barthalomew the Revered. Show him the Keepsake of Remembrance and tell him all that you have discovered.
    .turnin 5462 >>Turn in The Dying, Ras Frostwhisper
    .accept 5463 >>Accept Menethil's Gift
    .target Leonid Barthalomew the Revered
step
    .goto Eastern Plaguelands,26.5,10.4
    >>Click |cRXP_PICK_Menethil's Gift|r inside Stratholme
    >>Travel to Stratholme and find Menethil's Gift. Place the Keepsake of Remembrance upon the unholy ground.
    .turnin 5463 >>Turn in Menethil's Gift
    .accept 5464 >>Accept Menethil's Gift
step
    .goto Eastern Plaguelands,71.9,48.3
    >>Talk to |cRXP_FRIENDLY_Leonid Barthalomew the Revered|r
    >>Take the Soulbound Keepsake to Leonid Barthalomew in Eastern Plaguelands.
    .turnin 5464 >>Turn in Menethil's Gift
    .accept 5465 >>Accept Soulbound Keepsake
    .target Leonid Barthalomew the Revered
step
    .goto Western Plaguelands,70.6,74.1
    >>Talk to |cRXP_FRIENDLY_Magistrate Marduke|r
    >>Return to Magistrate Marduke in Caer Darrow. Show him the Soulbound Keepsake.
    .turnin 5465 >>Turn in Soulbound Keepsake
    .accept 5466 >>Accept The Lich, Ras Frostwhisper
    .target Magistrate Marduke
step
    .goto Western Plaguelands,69.7,73.2
    >>Find Ras Frostwhisper in the Scholomance. When you have found him, use the Soulbound Keepsake on his undead visage. Should you succeed in reverting him to a mortal, strike him down and recover the Human Head of Ras Frostwhisper. Take the head back to Magistrate Marduke.
    >>Get |cRXP_LOOT_Human Head of Ras Frostwhisper|r from |cRXP_ENEMY_Ras Frostwhisper|r inside Scholomance
    >>|cRXP_WARN_Ras Frostwhisper is a level 62 ELITE. This is a dungeon: go with a group.|r
    .complete 5466,1
    .mob Ras Frostwhisper
step
    .goto Western Plaguelands,70.6,74.1
    >>Talk to |cRXP_FRIENDLY_Magistrate Marduke|r
    .turnin 5466 >>Turn in The Lich, Ras Frostwhisper
    .target Magistrate Marduke
]])
