-- Gold 60 > Silithus  (local build, test version, 0.8.0)
-- Gold routes for level 60 Horde characters: paying quests of the zone in walking order.
-- Quest gold: warcraftdb (Forever build 1.60.1, after the Nov 10 gold hotfix). Sell prices: Forever client
-- ItemSparse. NPCs, spawns and chains: QuestieDB Forever 1.1.4. Not played in game yet.
--
--   Silithus - solo route: 14 quests, about 32g 00s
--   Silithus - hive elites (group): 5 quests, about 15g 83s
local _, ns = ...
if not ns.enabled then return end
local GROUP = ns.GOLD

-------------------------------------------------------------------------------
-- Silithus - solo route
-------------------------------------------------------------------------------
RXPGuides.RegisterGuide(GROUP, [[
#forever
#version 1
<< Horde
#subgroup Silithus
#name Silithus - solo route (~32g)

step
    .goto Silithus,48.6,37.8
    >>|cRXP_WARN_Gold route: 14 quests, about 32g (24g 49s quest gold + 7g 51s from selling rewards). Cenarion Hold. Deathclasp (level 59 elite scorpion) is the only elite; skip it if it is too much solo.|r
    >>Talk to |cRXP_FRIENDLY_Bor Wildmane|r
    .accept 8318 >>Accept Secret Communication
    .target Bor Wildmane
step
    .goto Silithus,48.6,37.9
    >>Talk to |cRXP_FRIENDLY_Huum Wildmane|r
    .accept 8320 >>Accept Twilight Geolords
    .target Huum Wildmane
step
    .goto Silithus,49.7,37.5
    >>Talk to |cRXP_FRIENDLY_Geologist Larksbane|r
    .accept 8284 >>Accept The Twilight Mystery
    .target Geologist Larksbane
step
    .goto Silithus,51.1,38.3
    >>Talk to |cRXP_FRIENDLY_Windcaller Proudhorn|r
    .accept 8280 >>Accept Securing the Supply Lines
    .target Windcaller Proudhorn
step
    .goto Silithus,51.4,38.3
    >>Click |cRXP_PICK_Wanted Poster: Deathclasp|r
    .accept 8283 >>Accept Wanted - Deathclasp, Terror of the Sands
step
    .goto Silithus,51.6,38.6
    >>Talk to |cRXP_FRIENDLY_Beetix Ficklespragg|r
    .accept 8277 >>Accept Deadly Desert Venom
    .target Beetix Ficklespragg
step
    .goto Silithus,49.2,34.2
    >>Talk to |cRXP_FRIENDLY_Commander Mar'alith|r
    .accept 8304 >>Accept Dearest Natalia
    .target Commander Mar'alith
step
    .goto Silithus,25.5,33.1
    >>Kill 10 Twilight Geolords, then return to Huum Wildmane in Cenarion Hold.
    >>Kill |cRXP_ENEMY_Twilight Geolord|r
    >>|cRXP_WARN_Spawns spread between roughly 17,31 and 41,88.|r
    .complete 8320,1
    .mob Twilight Geolord
step
    .goto Silithus,21.5,7.6
    >>Geologist Larksbane at Cenarion Hold in Silithus wants you to collect 8 Twilight Tablet Fragments.
    >>Get |cRXP_LOOT_Twilight Tablet Fragment|r from |cRXP_PICK_Twilight Tablet Fragment|r, |cRXP_PICK_Twilight Tablet Fragment|r
    >>|cRXP_WARN_Spawns spread between roughly 19,7 and 28,22.|r
    .complete 8284,1
step
    .goto Silithus,55.9,17.7
    >>Windcaller Proudhorn at Cenarion Hold in Silithus wants you to kill 15 Dredge Strikers.
    >>Kill |cRXP_ENEMY_Dredge Striker|r
    >>|cRXP_WARN_Spawns spread between roughly 31,11 and 73,47.|r
    .complete 8280,1
    .mob Dredge Striker
step
    .goto Silithus,58.1,18.0
    >>Get |cRXP_LOOT_Sand Skitterer Fang|r from |cRXP_ENEMY_Sand Skitterer|r
    >>|cRXP_WARN_Spawns spread between roughly 30,9 and 76,45.|r
    .complete 8277,2
    .mob Sand Skitterer
step
    .goto Silithus,64.3,27.0
    >>Beetix Ficklespragg at Cenarion Hold in Silithus wants you to gather 8 Stonelash Scorpid Stingers and 8 Sand Skitterer Fangs. Return to her when you have completed the task.
    >>Get |cRXP_LOOT_Stonelash Scorpid Stinger|r from |cRXP_ENEMY_Stonelash Scorpid|r
    >>|cRXP_WARN_Spawns spread between roughly 31,11 and 76,45.|r
    .complete 8277,1
    .mob Stonelash Scorpid
step
    .goto Silithus,51.6,38.6
    >>Talk to |cRXP_FRIENDLY_Beetix Ficklespragg|r
    .turnin 8277 >>Turn in Deadly Desert Venom
    >>|cRXP_WARN_Reward: |r1g 67s gold
    .accept 8278 >>Accept Noggle's Last Hope
    .target Beetix Ficklespragg
step
    .goto Silithus,51.1,38.3
    >>Talk to |cRXP_FRIENDLY_Windcaller Proudhorn|r
    .turnin 8280 >>Turn in Securing the Supply Lines
    >>|cRXP_WARN_Reward: |r1g 67s gold
    .accept 8281 >>Accept Stepping Up Security
    .target Windcaller Proudhorn
step
    .goto Silithus,49.7,37.5
    >>Talk to |cRXP_FRIENDLY_Geologist Larksbane|r
    .turnin 8284 >>Turn in The Twilight Mystery
    >>|cRXP_WARN_Reward: |r2g 11s gold
    .accept 8285 >>Accept The Deserter
    .target Geologist Larksbane
step
    .goto Silithus,48.6,37.9
    >>Talk to |cRXP_FRIENDLY_Huum Wildmane|r
    .turnin 8320 >>Turn in Twilight Geolords
    >>|cRXP_WARN_Reward: |r2g 43s gold
    .accept 8321 >>Accept Vyral the Vile
    .target Huum Wildmane
step
    .goto Silithus,39.5,60.8
    >>Get |cRXP_LOOT_Stonelash Pincer Stinger|r from |cRXP_ENEMY_Stonelash Pincer|r
    >>|cRXP_WARN_Spawns spread between roughly 19,27 and 65,66.|r
    .complete 8278,2
    .mob Stonelash Pincer
step
    .goto Silithus,41.3,88.5
    >>|cRXP_FRIENDLY_Rutgar Glyphshaper|r
    .complete 8304,2
step
    .goto Silithus,40.8,88.9
    >>Commander Mar'alith at Cenarion Hold in Silithus wants you to question the inhabitants of Bronzebeard's Encampment. You will find Bronzebeard's Encampment south of Cenarion Hold. Once you have gathered the requested information, return to Commander Mar'alith.
    >>|cRXP_FRIENDLY_Frankal Stonebridge|r
    .complete 8304,1
step
    .goto Silithus,45.1,92.3
    >>Bring Deathclasp's Pincer to Vish Kozus, Captain of the Guard.
    >>Get |cRXP_LOOT_Deathclasp's Pincer|r from |cRXP_ENEMY_Deathclasp|r
    >>|cRXP_WARN_Deathclasp is a level 59 ELITE.|r
    .complete 8283,1
    .mob Deathclasp
step
    .goto Silithus,67.2,69.8
    >>Talk to |cRXP_FRIENDLY_Hermit Ortell|r
    >>Take the restored tablet to Hermit Ortell in Silithus.
    .turnin 8285 >>Turn in The Deserter
    >>|cRXP_WARN_Reward: |r1g 38s gold
    .accept 8279 >>Accept The Twilight Lexicon
    .target Hermit Ortell
step
    .goto Silithus,72.4,15.6
    >>Bring Vyral's Signet Ring to Huum Wildmane in Cenarion Hold.
    >>Get |cRXP_LOOT_Vyral's Signet Ring|r from |cRXP_ENEMY_Vyral the Vile|r
    .complete 8321,1
    .mob Vyral the Vile
step
    .goto Silithus,50.8,33.6
    >>Talk to |cRXP_FRIENDLY_Vish Kozus|r
    .turnin 8283 >>Turn in Wanted - Deathclasp, Terror of the Sands
    >>|cRXP_WARN_Reward: |r1g 80s gold|cRXP_WARN_ + |rpick |cff1eff00|Hitem:20647|h[Black Crystal Dagger]|h|r (sells 4g)|cRXP_WARN_  = about 5g 80s|r
    .target Vish Kozus
step
    .goto Silithus,40.9,42.2
    >>Bring 10 Encrypted Twilight Texts to Bor Wildmane in Cenarion Hold.
    >>Get |cRXP_LOOT_Encrypted Twilight Text|r from |cRXP_ENEMY_Twilight Keeper Havunth|r, |cRXP_ENEMY_Twilight Avenger|r, |cRXP_ENEMY_Twilight Geolord|r, |cRXP_ENEMY_Twilight Stonecaller|r
    .complete 8318,1
    .mob Twilight Keeper Havunth
    .mob Twilight Avenger
    .mob Twilight Geolord
    .mob Twilight Stonecaller
step
    .goto Silithus,40.9,42.2
    >>Get |cRXP_LOOT_Twilight Lexicon - Chapter 3|r from |cRXP_ENEMY_Twilight Keeper Havunth|r
    .complete 8279,3
    .mob Twilight Keeper Havunth
step
    .goto Silithus,32.8,41.1
    >>Windcaller Proudhorn at Cenarion Hold in Silithus wants you to slay 20 Dredge Crushers.
    >>Kill |cRXP_ENEMY_Dredge Crusher|r
    >>|cRXP_WARN_Spawns spread between roughly 20,27 and 63,66.|r
    .complete 8281,1
    .mob Dredge Crusher
step
    .goto Silithus,26.4,36.6
    >>Bring the three chapters of the Twilight Lexicon to Hermit Ortell in Silithus.
    >>Get |cRXP_LOOT_Twilight Lexicon - Chapter 1|r from |cRXP_ENEMY_Twilight Keeper Mayna|r
    .complete 8279,1
    .mob Twilight Keeper Mayna
step
    .goto Silithus,16.1,86.4
    >>Get |cRXP_LOOT_Twilight Lexicon - Chapter 2|r from |cRXP_ENEMY_Twilight Keeper Exeter|r
    .complete 8279,2
    .mob Twilight Keeper Exeter
step
    .goto Silithus,27.4,80.0
    >>Beetix Ficklespragg at Cenarion Hold in Silithus wants you to gather 3 Stonelash Pincer Stingers, 3 Stonelash Flayer Stingers and 3 Rock Stalker Fangs.
    >>Get |cRXP_LOOT_Stonelash Flayer Stinger|r from |cRXP_ENEMY_Stonelash Flayer|r
    >>|cRXP_WARN_Spawns spread between roughly 20,66 and 67,92.|r
    .complete 8278,1
    .mob Stonelash Flayer
step
    .goto Silithus,34.3,77.5
    >>Get |cRXP_LOOT_Rock Stalker Fang|r from |cRXP_ENEMY_Rock Stalker|r
    >>|cRXP_WARN_Spawns spread between roughly 19,66 and 66,91.|r
    .complete 8278,3
    .mob Rock Stalker
step
    .goto Silithus,67.2,69.8
    >>Talk to |cRXP_FRIENDLY_Hermit Ortell|r
    .turnin 8279 >>Turn in The Twilight Lexicon
    >>|cRXP_WARN_Reward: |r90s gold
    .accept 8323 >>Accept True Believers
    .accept 8287 >>Accept A Terrible Purpose
    .target Hermit Ortell
step
    .goto Silithus,40.9,42.2
    >>Hermit Ortell wants you to bring him 10 Encrypted Twilight Texts
    >>Get |cRXP_LOOT_Encrypted Twilight Text|r from |cRXP_ENEMY_Twilight Keeper Havunth|r, |cRXP_ENEMY_Twilight Avenger|r, |cRXP_ENEMY_Twilight Geolord|r, |cRXP_ENEMY_Twilight Stonecaller|r
    .complete 8323,1
    .mob Twilight Keeper Havunth
    .mob Twilight Avenger
    .mob Twilight Geolord
    .mob Twilight Stonecaller
step
    .goto Silithus,48.6,37.9
    >>Talk to |cRXP_FRIENDLY_Huum Wildmane|r
    .turnin 8321 >>Turn in Vyral the Vile
    >>|cRXP_WARN_Reward: |r90s gold|cRXP_WARN_ + |rpick |cff1eff00|Hitem:20649|h[Sunprism Pendant]|h|r (sells 2g 24s)|cRXP_WARN_  = about 3g 14s|r
    .target Huum Wildmane
step
    .goto Silithus,48.6,37.8
    >>Talk to |cRXP_FRIENDLY_Bor Wildmane|r
    .turnin 8318 >>Turn in Secret Communication
    >>|cRXP_WARN_Reward: |r2g 88s gold
    .target Bor Wildmane
step
    .goto Silithus,49.2,34.2
    >>Talk to |cRXP_FRIENDLY_Commander Mar'alith|r
    .turnin 8304 >>Turn in Dearest Natalia
    >>|cRXP_WARN_Reward: |r1g 98s gold
    >>Take the Decoded Tablet Parchment to Commander Mar'alith.
    .turnin 8287 >>Turn in A Terrible Purpose
    >>|cRXP_WARN_Reward: |r2g 88s gold
    .target Commander Mar'alith
step
    .goto Silithus,51.1,38.3
    >>Talk to |cRXP_FRIENDLY_Windcaller Proudhorn|r
    .turnin 8281 >>Turn in Stepping Up Security
    >>|cRXP_WARN_Reward: |r2g 31s gold
    .target Windcaller Proudhorn
step
    .goto Silithus,51.6,38.6
    >>Talk to |cRXP_FRIENDLY_Beetix Ficklespragg|r
    .turnin 8278 >>Turn in Noggle's Last Hope
    >>|cRXP_WARN_Reward: |r65s gold|cRXP_WARN_ + |r|cffffffff|Hitem:13446|h[Major Healing Potion]|h|r (sells 10s)|cRXP_WARN_ + |r|cffffffff|Hitem:13444|h[Major Mana Potion]|h|r (sells 15s)|cRXP_WARN_  = about 1g 90s|r
    .target Beetix Ficklespragg
step
    .goto Silithus,67.2,69.8
    >>Talk to |cRXP_FRIENDLY_Hermit Ortell|r
    .turnin 8323 >>Turn in True Believers
    >>|cRXP_WARN_Reward: |r90s gold
    .target Hermit Ortell
]])

-------------------------------------------------------------------------------
-- Silithus - hive elites (group)
-------------------------------------------------------------------------------
RXPGuides.RegisterGuide(GROUP, [[
#forever
#version 1
<< Horde
#subgroup Silithus
#name Silithus - hive elites (group) (~16g)

step
    .goto Silithus,49.2,34.2
    >>|cRXP_WARN_Gold route: 5 quests, about 15g 83s (11g 14s quest gold + 4g 69s from selling rewards). Hive'Ashi, Hive'Zora and Hive'Regal are full of level 57-59 elite silithids: bring 2-3 people. Brann Bronzebeard's Lost Letter is a random drop from Hive'Ashi silithids.|r
    >>Talk to |cRXP_FRIENDLY_Commander Mar'alith|r
    .accept 8304 >>Accept Dearest Natalia
    .target Commander Mar'alith
step
    .goto Silithus,41.3,88.5
    >>|cRXP_FRIENDLY_Rutgar Glyphshaper|r
    .complete 8304,2
step
    .goto Silithus,40.8,88.9
    >>Commander Mar'alith at Cenarion Hold in Silithus wants you to question the inhabitants of Bronzebeard's Encampment. You will find Bronzebeard's Encampment south of Cenarion Hold. Once you have gathered the requested information, return to Commander Mar'alith.
    >>|cRXP_FRIENDLY_Frankal Stonebridge|r
    .complete 8304,1
step
    .goto Silithus,49.2,34.2
    >>Talk to |cRXP_FRIENDLY_Commander Mar'alith|r
    .turnin 8304 >>Turn in Dearest Natalia
    >>|cRXP_WARN_Reward: |r1g 98s gold
    .target Commander Mar'alith
step
    .goto Silithus,40.8,88.9
    >>Talk to |cRXP_FRIENDLY_Frankal Stonebridge|r
    .accept 8310 >>Accept Breaking the Code
    .target Frankal Stonebridge
step
    .goto Silithus,41.3,88.5
    >>Talk to |cRXP_FRIENDLY_Rutgar Glyphshaper|r
    .accept 8309 >>Accept Glyph Chasing
    .target Rutgar Glyphshaper
step
    .goto Silithus,61.0,84.0
    >>Get |cRXP_LOOT_Hive'Regal Rubbing|r from |cRXP_PICK_Hive'Regal Glyphed Crystal|r
    .complete 8309,3
step
    .goto Silithus,62,80.3
    >>Get |cRXP_LOOT_Hive'Regal Silithid Brain|r from |cRXP_ENEMY_Hive'Regal Ambusher|r, |cRXP_ENEMY_Hive'Regal Burrower|r, |cRXP_ENEMY_Hive'Regal Spitfire|r, |cRXP_ENEMY_Hive'Regal Slavemaker|r
    >>|cRXP_WARN_Hive'Regal Ambusher is a level 59 ELITE. Hive'Regal Burrower is a level 59 ELITE. Hive'Regal Spitfire is a level 59 ELITE. Hive'Regal Slavemaker is a level 59 ELITE. Spawns spread between roughly 48,72 and 66,99.|r
    .complete 8310,3
    .mob Hive'Regal Ambusher
    .mob Hive'Regal Burrower
    .mob Hive'Regal Spitfire
    .mob Hive'Regal Slavemaker
step
    .goto Silithus,51.0,43.0
    .itemcount 20461,1
    >>Right-click |cRXP_LOOT_Brann Bronzebeard's Lost Letter|r (drops from Hive'Ashi Stinger, Hive'Ashi Worker, Hive'Ashi Defender) to start the quest
    .use 20461
    .accept 8308 >>Accept Brann Bronzebeard's Lost Letter
    >>|cRXP_WARN_Optional: random drop. The step skips itself if you do not have the item.|r
step
    .goto Silithus,51.0,43.0
    >>Frankal Stonebridge at Bronzebeard's Encampment in Silithus wants you to recover a Hive'Zora Silithid Brain, Hive'Ashi Silithid Brain, and a Hive'Regal Silithid Brain. Return to Frankal when you have completed this task.
    >>Get |cRXP_LOOT_Hive'Ashi Silithid Brain|r from |cRXP_ENEMY_Hive'Ashi Stinger|r, |cRXP_ENEMY_Hive'Ashi Worker|r, |cRXP_ENEMY_Hive'Ashi Defender|r, |cRXP_ENEMY_Hive'Ashi Sandstalker|r
    >>|cRXP_WARN_Hive'Ashi Stinger is a level 57 ELITE. Hive'Ashi Worker is a level 57 ELITE. Hive'Ashi Defender is a level 58 ELITE. Hive'Ashi Sandstalker is a level 58 ELITE. Spawns spread between roughly 42,12 and 56,49.|r
    .complete 8310,1
    .mob Hive'Ashi Stinger
    .mob Hive'Ashi Worker
    .mob Hive'Ashi Defender
    .mob Hive'Ashi Sandstalker
step
    .goto Silithus,50.9,26.8
    >>Rutgar Glyphshaper at Bronzebeard's Encampment in Silithus wants you to venture to Hive'Ashi, Hive'Zora, and Hive'Regal and recover Glyphed Rubbings from the Glyphed Crystals of each hive. Use the Geologist's Transcription Kit to make a reasonable facsimile of the ancient glyphs. Return to Rutgar Glyphshaper when you complete this task.
    >>Get |cRXP_LOOT_Hive'Ashi Rubbing|r from |cRXP_PICK_Hive'Ashi Glyphed Crystal|r
    .complete 8309,1
step
    .goto Silithus,26.6,59.7
    >>Get |cRXP_LOOT_Hive'Zora Silithid Brain|r from |cRXP_ENEMY_Hive'Zora Waywatcher|r, |cRXP_ENEMY_Hive'Zora Tunneler|r, |cRXP_ENEMY_Hive'Zora Wasp|r, |cRXP_ENEMY_Hive'Zora Reaver|r
    >>|cRXP_WARN_Hive'Zora Waywatcher is a level 58 ELITE. Hive'Zora Tunneler is a level 58 ELITE. Hive'Zora Reaver is a level 59 ELITE. Spawns spread between roughly 20,48 and 35,71.|r
    .complete 8310,2
    .mob Hive'Zora Waywatcher
    .mob Hive'Zora Tunneler
    .mob Hive'Zora Wasp
    .mob Hive'Zora Reaver
step
    .goto Silithus,37.3,62.5
    >>Get |cRXP_LOOT_Hive'Zora Rubbing|r from |cRXP_PICK_Hive'Zora Glyphed Crystal|r
    .complete 8309,2
step
    .goto Silithus,40.8,88.9
    >>Talk to |cRXP_FRIENDLY_Frankal Stonebridge|r
    .turnin 8310 >>Turn in Breaking the Code
    >>|cRXP_WARN_Reward: |r3g 84s gold
    .target Frankal Stonebridge
step
    .goto Silithus,41.3,88.5
    >>Talk to |cRXP_FRIENDLY_Rutgar Glyphshaper|r
    >>Take Brann Bronzebeard's Letter to Bronzebeard's Encampment in southern Silithus.
    .target Rutgar Glyphshaper
    .turnin 8308 >>Turn in Brann Bronzebeard's Lost Letter
    >>|cRXP_WARN_Reward: |r|cff1eff00|Hitem:20723|h[Brann's Trusty Pick]|h|r (sells 4g 69s)|cRXP_WARN_  = about 4g 69s|r
    .isOnQuest 8308
step
    .goto Silithus,41.3,88.5
    >>Talk to |cRXP_FRIENDLY_Rutgar Glyphshaper|r
    >>Take Brann Bronzebeard's Letter to Bronzebeard's Encampment in southern Silithus.
    .target Rutgar Glyphshaper
    .turnin 8309 >>Turn in Glyph Chasing
    >>|cRXP_WARN_Reward: |r3g 84s gold
    .accept 8314 >>Accept Unraveling the Mystery
step
    .goto Silithus,49.7,37.5
    >>Talk to |cRXP_FRIENDLY_Geologist Larksbane|r
    >>Rutgar Glyphshaper at Bronzebeard's Encampment wants you to deliver the Glyphed Crystal Prism to Geologist Larksbane at the Cenarion Hold in Silithus.
    .turnin 8314 >>Turn in Unraveling the Mystery
    >>|cRXP_WARN_Reward: |r1g 48s gold
    .target Geologist Larksbane
]])
