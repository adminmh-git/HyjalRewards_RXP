-- Gold 60 > Mount Hyjal  (local build, test version, 0.8.0)
-- Gold routes for level 60 Horde characters: paying quests of the zone in walking order.
-- Quest gold: warcraftdb (Forever build 1.60.1, after the Nov 10 gold hotfix). Sell prices: Forever client
-- ItemSparse. NPCs, spawns and chains: QuestieDB Forever 1.1.4. Not played in game yet.
--
--   Mount Hyjal - leftovers route: 16 quests, about 25g 78s
local _, ns = ...
if not ns.enabled then return end
local GROUP = ns.GOLD

-------------------------------------------------------------------------------
-- Mount Hyjal - leftovers route
-------------------------------------------------------------------------------
RXPGuides.RegisterGuide(GROUP, [[
#forever
#version 1
<< Horde
#subgroup Mount Hyjal
#name Mount Hyjal - leftovers route (~26g)

step
    .goto Mount Hyjal,13.8,53.1
    >>|cRXP_WARN_Gold route: 16 quests, about 25g 78s (7g 30s quest gold + 18g 47s from selling rewards). Paying Hyjal quests that the Hyjal 56-60 Horde leveling guide does not cover. Use that guide for the rest of Hyjal.|r
    >>Talk to |cRXP_FRIENDLY_Kal'tinzan|r
    .accept 95769 >>Accept Threading a Solution
    .target Kal'tinzan
step
    .goto Mount Hyjal,12.9,52.9
    >>Talk to |cRXP_FRIENDLY_Ortak Lomgok|r
    .accept 97119 >>Accept Now We're Cooking
    .target Ortak Lomgok
step
    >>Bring 6 Savory Stag Sliders to Ortak Lomgok in Elderwild.
    >>Get |cRXP_LOOT_Savory Stag Sliders|r
    >>|cRXP_WARN_The quest data has no spawn points for this.|r
    .complete 97119,1
step
    .goto Mount Hyjal,12.9,52.9
    >>Talk to |cRXP_FRIENDLY_Ortak Lomgok|r
    .turnin 97119 >>Turn in Now We're Cooking
    >>|cRXP_WARN_Reward: |r|cffffffff|Hitem:250179|h[Recipe: Steaming Stag Steak]|h|r (sells 2g 50s)|cRXP_WARN_ + |r|cffffffff|Hitem:250071|h[Steaming Stag Steak]|h|r (sells 0)|cRXP_WARN_  = about 2g 80s|r
    .target Ortak Lomgok
step
    >>Bring 6 Bolts of Runecloth to Mez'dan in Elderwild on Mount Hyjal.
    >>Get |cRXP_LOOT_Bolt of Runecloth|r from |cRXP_PICK_Felsteel Chest|r
    >>|cRXP_WARN_The quest data has no spawn points for this.|r
    .complete 95769,1
step
    .goto Mount Hyjal,13.8,53.1
    >>Talk to |cRXP_FRIENDLY_Kal'tinzan|r
    .turnin 95769 >>Turn in Threading a Solution
    >>|cRXP_WARN_Reward: |r|cff1eff00|Hitem:274721|h[Tattered Sandals]|h|r (sells 1g 13s)|cRXP_WARN_ + |r|cff1eff00|Hitem:254124|h[Pattern: Runecloth Cuffs]|h|r (sells 2g 50s)|cRXP_WARN_  = about 3g 63s|r
    .target Kal'tinzan
step
    .goto Mount Hyjal,20.6,71.7
    >>Talk to |cRXP_FRIENDLY_Brerufa|r
    .accept 93952 >>Accept Balance Through Strength
    .target Brerufa
step
    .goto Mount Hyjal,21.8,79.0
    >>Talk to |cRXP_FRIENDLY_Elder Mistpaw|r
    .accept 95107 >>Accept Deeproar Down
    .accept 93832 >>Accept Shatter the Stonewatchers
    .target Elder Mistpaw
step
    .goto Mount Hyjal,37.9,68.4
    >>Defeat 9 Deadwood Den Guardians and return to Brerufa.
    >>Kill |cRXP_ENEMY_Deadwood Den Guardian|r
    .complete 93952,1
    .mob Deadwood Den Guardian
step
    .goto Mount Hyjal,24.8,61.9
    >>Kill Chieftain Deeproar and return his staff to Elder Pinespeaker in Barkskin Burrow.
    >>Kill |cRXP_ENEMY_Chieftain Deeproar|r
    .complete 95107,1
    .mob Chieftain Deeproar
    >>Get |cRXP_LOOT_Broken Staff|r from |cRXP_ENEMY_Chieftain Deeproar|r
    .complete 95107,2
    .mob Chieftain Deeproar
step
    .goto Mount Hyjal,20.6,71.7
    >>Talk to |cRXP_FRIENDLY_Brerufa|r
    .turnin 93952 >>Turn in Balance Through Strength
    >>|cRXP_WARN_Reward: |r1g 18s gold
    .accept 92111 >>Accept Of Friend and Fur
    .target Brerufa
step
    .goto Mount Hyjal,21.1,80.2
    >>Talk to |cRXP_FRIENDLY_Osi Mistpaw|r
    >>Enter Barkskin Burrow and find the furbolg they call Osi.
    .turnin 92111 >>Turn in Of Friend and Fur
    .accept 93831 >>Accept Sweetpaw Jam
    .target Osi Mistpaw
step
    .goto Mount Hyjal,30.1,76.1
    >>Gather 30 Bear Berries from Hyjal and return to Osi Mistpaw.
    >>Get |cRXP_LOOT_Bear Berries|r from |cRXP_PICK_Bear Berries|r
    >>|cRXP_WARN_Spawns spread between roughly 11,44 and 40,83.|r
    .complete 93831,1
step
    .goto Mount Hyjal,21.1,80.2
    >>Talk to |cRXP_FRIENDLY_Osi Mistpaw|r
    .turnin 93831 >>Turn in Sweetpaw Jam
    >>|cRXP_WARN_Reward: |r|cffffffff|Hitem:267341|h[Sweetpaw Jam]|h|r (sells 2s)|cRXP_WARN_  = about 37s|r
    .accept 91697 >>Accept Meet the Elders
    .target Osi Mistpaw
step
    .goto Mount Hyjal,21.8,79.2
    >>Talk to |cRXP_FRIENDLY_Elder Pinespeaker|r
    .turnin 95107 >>Turn in Deeproar Down
    >>|cRXP_WARN_Reward: |rpick |cff1eff00|Hitem:275291|h[Staff of the Deeproar]|h|r (sells 4g 79s)|cRXP_WARN_  = about 4g 79s|r
    .accept 95108 >>Accept Mystic Mix
    .target Elder Pinespeaker
step
    .goto Mount Hyjal,21.8,79.0
    >>Talk to |cRXP_FRIENDLY_Elder Mistpaw|r
    >>Find and speak with Elder Mistpaw and Elder Pinespeaker within Barkskin Burrow.
    .turnin 91697 >>Turn in Meet the Elders
    >>Kill two Deadwood Death Mystics and destroy two Deadwood Cauldrons within Deadwood Den.
    .turnin 95108 >>Turn in Mystic Mix
    >>|cRXP_WARN_Reward: |r1g 27s gold
    .target Elder Mistpaw
step
    .goto Mount Hyjal,18.5,78.6
    >>Talk to |cRXP_FRIENDLY_Thobon Sapclaw|r
    .accept 93827 >>Accept Windswept Wards
    .target Thobon Sapclaw
step
    .goto Mount Hyjal,22.9,46
    >>Destroy 6 Eternal Sentry gargoyles in the destroyed Alliance base in upper Hyjal and return to Elder Mistpaw.
    >>Kill |cRXP_ENEMY_Eternal Sentry|r
    .complete 93832,1
    .mob Eternal Sentry
step
    .goto Mount Hyjal,48.5,55.7
    >>Collect 16 Enchanted Harpy Amulet and return to Thobon Sapclaw.
    >>Get |cRXP_LOOT_Enchanted Harpy Amulet|r from |cRXP_ENEMY_Wormwing Harpy|r, |cRXP_ENEMY_Wormwing Windwitch|r, |cRXP_ENEMY_Wormwing Ambusher|r, |cRXP_ENEMY_Zarrat Wormwing|r
    .complete 93827,1
    .mob Wormwing Harpy
    .mob Wormwing Windwitch
    .mob Wormwing Ambusher
    .mob Zarrat Wormwing
step
    .goto Mount Hyjal,60.1,61.2
    >>Talk to |cRXP_FRIENDLY_Kaylaena Springwhisper|r
    .accept 92008 >>Accept Premiere Parts
    .target Kaylaena Springwhisper
step
    .goto Mount Hyjal,60.1,61.2
    >>Talk to |cRXP_FRIENDLY_Nami|r
    >>Retrieve Kaylaena Springbolt's parts order from Nami in Everlook.
    .turnin 92008 >>Turn in Premiere Parts
    .accept 92009 >>Accept Crate Expectations
    .target Nami
step
    .goto Mount Hyjal,60.4,62.1
    >>Gently transport the crate of parts and baubles to Kaylaena Springwhisper in Mount Hyjal.
    .complete 92009,1
step
    .goto Mount Hyjal,60.1,61.2
    >>Talk to |cRXP_FRIENDLY_Kaylaena Springwhisper|r
    .turnin 92009 >>Turn in Crate Expectations
    >>|cRXP_WARN_Reward: |r1g 45s gold
    .accept 92011 >>Accept Rubble Rummage
    .target Kaylaena Springwhisper
step
    .goto Mount Hyjal,68.8,50.6
    >>Talk to |cRXP_FRIENDLY_Tiala Whitemane|r
    .accept 99670 >>Accept Return to Jereman
    .target Tiala Whitemane
step
    .goto Mount Hyjal,59.8,44.0
    >>Get |cRXP_LOOT_Calcified Excrement|r from |cRXP_PICK_Calcified Excrement|r
    >>|cRXP_WARN_Spawns spread between roughly 46,26 and 63,47.|r
    .complete 92011,2
step
    .goto Mount Hyjal,53.7,38.2
    >>Get |cRXP_LOOT_Warped Metal Scrap|r from |cRXP_PICK_Tarnished Shield Dome|r, |cRXP_PICK_Rusting Metal Chunk|r
    >>|cRXP_WARN_Spawns spread between roughly 49,28 and 61,43.|r
    .complete 92011,3
step
    .goto Mount Hyjal,53.1,34.1
    >>Scavenge the remains of the Horde base and return 5 Frayed Wire, 5 Scrap Metal, and 5 Calcified Excrement to Kaylaena.
    >>Get |cRXP_LOOT_Frayed Wire|r from |cRXP_PICK_Tangle of Wire|r
    >>|cRXP_WARN_Spawns spread between roughly 48,29 and 64,45.|r
    .complete 92011,1
step
    .goto Mount Hyjal,41.3,45.3
    >>Talk to |cRXP_FRIENDLY_Jereman|r
    >>Return to Jereman at the Cradle of Tranquility.
    .turnin 99670 >>Turn in Return to Jereman
    >>|cRXP_WARN_Reward: |r|cff0070dd|Hitem:275738|h[Jereman's Bauble]|h|r (sells 2g 9s)|cRXP_WARN_  = about 2g 9s|r
    .target Jereman
step
    .goto Mount Hyjal,60.1,61.2
    >>Talk to |cRXP_FRIENDLY_Kaylaena Springwhisper|r
    .turnin 92011 >>Turn in Rubble Rummage
    .accept 92328 >>Accept Siegecraft
    >>Turn the two gears and connect the two battery terminals on both sides of Kaylaena's Glaive Thrower.
    .turnin 92328 >>Turn in Siegecraft
    .accept 92329 >>Accept Drum Up Trouble
    >>Walk to the ridge south of Kaylaena's workshop and find a way to make a loud distracting commotion to draw the chimaera Ghansurok in range to be attacked.
    .turnin 92329 >>Turn in Drum Up Trouble
    >>|cRXP_WARN_Reward: |rpick |cff1eff00|Hitem:275701|h[Copper Plated Pipe]|h|r (sells 4g 76s)|cRXP_WARN_  = about 4g 76s|r
    .target Kaylaena Springwhisper
step
    .goto Mount Hyjal,21.8,79.0
    >>Talk to |cRXP_FRIENDLY_Elder Mistpaw|r
    .turnin 93832 >>Turn in Shatter the Stonewatchers
    >>|cRXP_WARN_Reward: |r1g 27s gold
    .target Elder Mistpaw
step
    .goto Mount Hyjal,18.5,78.6
    >>Talk to |cRXP_FRIENDLY_Thobon Sapclaw|r
    .turnin 93827 >>Turn in Windswept Wards
    >>|cRXP_WARN_Reward: |r2g 11s gold
    .target Thobon Sapclaw
]])
