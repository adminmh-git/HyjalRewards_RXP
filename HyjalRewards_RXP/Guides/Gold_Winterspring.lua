-- Gold 60 > Winterspring + Felwood  (local build, test version, 0.8.0)
-- Gold routes for level 60 Horde characters: paying quests of the zone in walking order.
-- Quest gold: warcraftdb (Forever build 1.60.1, after the Nov 10 gold hotfix). Sell prices: Forever client
-- ItemSparse. NPCs, spawns and chains: QuestieDB Forever 1.1.4. Not played in game yet.
--
--   Felwood + Winterspring - route: 32 quests, about 54g 92s
local _, ns = ...
if not ns.enabled then return end
local GROUP = ns.GOLD

-------------------------------------------------------------------------------
-- Felwood + Winterspring - route
-------------------------------------------------------------------------------
RXPGuides.RegisterGuide(GROUP, [[
#forever
#version 1
<< Horde
#subgroup Winterspring + Felwood
#name Felwood + Winterspring - route (~55g)

step
    .goto Felwood,34.7,52.8
    >>|cRXP_WARN_Gold route: 32 quests, about 54g 92s (43g 24s quest gold + 11g 68s from selling rewards). Starts at Bloodvenom Post, goes through Timbermaw Hold to Everlook. The Winterfall furbolgs also give Timbermaw reputation.|r
    >>Talk to |cRXP_FRIENDLY_Trull Failbane|r
    .accept 4521 >>Accept Wild Guardians
    .target Trull Failbane
step
    .goto Felwood,34.8,52.7
    >>Talk to |cRXP_FRIENDLY_Dreka'Sur|r
    .accept 6162 >>Accept A Husband's Last Battle
    .target Dreka'Sur
step
    .goto Felwood,34.2,52.3
    >>Talk to |cRXP_FRIENDLY_Winna Hazzard|r
    .accept 4505 >>Accept Well of Corruption
    .target Winna Hazzard
step
    .goto Felwood,39.6,49.5
    .itemcount 13140,1
    >>Right-click |cRXP_LOOT_Blood Red Key|r (drops from Jaedenar Enforcer, Jaedenar Darkweaver, Jaedenar Warlock) to start the quest
    .use 13140
    .accept 5202 >>Accept A Strange Red Key
    >>|cRXP_WARN_Optional: random drop. The step skips itself if you do not have the item.|r
step
    .goto Felwood,36.2,55.5
    >>Talk to |cRXP_FRIENDLY_Captured Arko'narin|r
    >>Search through Jaedenar to discover what the Blood Red Key is used for.
    .target Captured Arko'narin
    .turnin 5202 >>Turn in A Strange Red Key
    >>|cRXP_WARN_Reward: |r1g 34s gold
    .isOnQuest 5202
step
    .goto Felwood,36.2,55.5
    >>Talk to |cRXP_FRIENDLY_Captured Arko'narin|r
    >>Search through Jaedenar to discover what the Blood Red Key is used for.
    .target Captured Arko'narin
    .accept 5203 >>Accept Rescue From Jaedenar
    .isQuestTurnedIn 5202
step
    .goto Felwood,35.5,59.1
    >>Escort Arko'narin to where Lightforge and her equipment are being held, and then protect her as you escape Shadow Hold. Afterwards, seek out Jessir Moonbow in Felwood to let her know what's happened to her friends.
    .complete 5203,1
    .isOnQuest 5203
step
    .goto Felwood,32.3,66.6
    >>Collect a sample of corrupted water from the Jadefire Satyrs' moonwell and bring it to Winna Hazzard at Bloodvenom Post.
    >>Get |cRXP_LOOT_Filled Flasket|r from |cRXP_PICK_Corrupted Moonwell Spell Focus (DND)|r
    .complete 4505,1
step
    .goto Felwood,34.2,52.3
    >>Talk to |cRXP_FRIENDLY_Winna Hazzard|r
    .turnin 4505 >>Turn in Well of Corruption
    >>|cRXP_WARN_Reward: |r1g 22s gold
    .accept 4506 >>Accept Corrupted Sabers
    .target Winna Hazzard
step
    .goto Felwood,34.3,52.3
    >>Take Winna's kitten to the corrupted moonwell, release it, then bring it back to Winna. Once you have returned to Winna, click on the cat to release it to Winna.
    .complete 4506,1
step
    .goto Felwood,34.2,52.3
    >>Talk to |cRXP_FRIENDLY_Winna Hazzard|r
    .turnin 4506 >>Turn in Corrupted Sabers
    >>|cRXP_WARN_Reward: |r1g 45s gold
    .target Winna Hazzard
step
    .goto Felwood,50.9,81.6
    >>Talk to |cRXP_FRIENDLY_Taronn Redfeather|r
    .accept 5156 >>Accept Verifying the Corruption
    .target Taronn Redfeather
step
    .goto Felwood,51.1,81.8
    >>Talk to |cRXP_FRIENDLY_Kelek Skykeeper|r
    .accept 86577 >>Accept A Sampling of Putrescence
    .target Kelek Skykeeper
step
    .goto Felwood,51.2,82.1
    >>Talk to |cRXP_FRIENDLY_Greta Mosshoof|r
    .accept 5155 >>Accept Forces of Jaedenar
    .target Greta Mosshoof
step
    .goto Felwood,48.7,82.1
    >>Get |cRXP_LOOT_Putrescent Wolf Organs|r from |cRXP_ENEMY_Felpaw Wolf|r, |cRXP_ENEMY_Felpaw Scavenger|r, |cRXP_ENEMY_Felpaw Ravager|r
    >>|cRXP_WARN_Spawns spread between roughly 37,73 and 56,91.|r
    .complete 86577,2
    .mob Felpaw Wolf
    .mob Felpaw Scavenger
    .mob Felpaw Ravager
step
    .goto Felwood,46.8,83.1
    >>Talk to |cRXP_FRIENDLY_Maybess Riverbreeze|r
    .accept 4102 >>Accept Cleansing Felwood
    .target Maybess Riverbreeze
step
    .goto Felwood,38.1,62.2
    >>Kill |cRXP_ENEMY_Jaedenar Cultist|r
    .complete 5155,4
    .mob Jaedenar Cultist
step
    .goto Felwood,38.0,62.1
    >>Kill |cRXP_ENEMY_Jaedenar Adept|r
    .complete 5155,3
    .mob Jaedenar Adept
step
    .goto Felwood,38.0,61.4
    >>Kill |cRXP_ENEMY_Jaedenar Guardian|r
    .complete 5155,2
    .mob Jaedenar Guardian
step
    .goto Felwood,38.4,61.1
    >>Enter Jaedenar and slay 4 Jaedenar Hounds, 4 Jaedenar Guardsmen, 6 Jaedenar Adepts, and 6 Jaedenar Cultists before returning to Greta Mosshoof in Felwood.
    >>Kill |cRXP_ENEMY_Jaedenar Hound|r
    .complete 5155,1
    .mob Jaedenar Hound
step
    .goto Felwood,59.1,19.9
    >>Bring 15 Blood Amber to Maybess Riverbreeze in Felwood.
    >>Get |cRXP_LOOT_Blood Amber|r from |cRXP_ENEMY_Warpwood Moss Flayer|r, |cRXP_ENEMY_Warpwood Shredder|r, |cRXP_ENEMY_Dessecus|r
    >>|cRXP_WARN_Dessecus is a level 56 RARE ELITE. Spawns spread between roughly 54,15 and 59,22.|r
    .complete 4102,1
    .mob Warpwood Moss Flayer
    .mob Warpwood Shredder
    .mob Dessecus
step
    .goto Felwood,51.4,82.0
    >>Talk to |cRXP_FRIENDLY_Jessir Moonbow|r
    .turnin 5203 >>Turn in Rescue From Jaedenar
    >>|cRXP_WARN_Reward: |r1g 34s gold
    .target Jessir Moonbow
    .isOnQuest 5203
step
    .goto Felwood,51.2,82.1
    >>Talk to |cRXP_FRIENDLY_Greta Mosshoof|r
    .turnin 5155 >>Turn in Forces of Jaedenar
    >>|cRXP_WARN_Reward: |r91s gold
    .accept 5157 >>Accept Collection of the Corrupt Water
    .target Greta Mosshoof
step
    .goto Felwood,46.8,83.1
    >>Talk to |cRXP_FRIENDLY_Maybess Riverbreeze|r
    .turnin 4102 >>Turn in Cleansing Felwood
    >>|cRXP_WARN_Reward: |r1g 34s gold
    .target Maybess Riverbreeze
step
    .goto Felwood,48.2,94.3
    >>Kill Overlord Ror and return his claw to Dreka'Sur at Bloodvenom Post in Felwood.
    >>Get |cRXP_LOOT_Overlord Ror's Claw|r from |cRXP_ENEMY_Overlord Ror|r
    .complete 6162,1
    .mob Overlord Ror
step
    .goto Winterspring,65.2,37.8
    >>Right-click |cRXP_LOOT_Empty Firewater Flask|r (drops from Winterfall Ursa, Winterfall Shaman, Winterfall Den Watcher) to start the quest
    .use 12771
    .accept 5083 >>Accept Winterfall Firewater
step
    .goto Winterspring,65.2,37.8
    .itemcount 20742,1
    >>Right-click |cRXP_LOOT_Winterfall Ritual Totem|r (drops from Winterfall Ursa, Winterfall Shaman, Winterfall Den Watcher) to start the quest
    .use 20742
    .accept 8471 >>Accept Winterfall Ritual Totem
    >>|cRXP_WARN_Optional: random drop. The step skips itself if you do not have the item.|r
step
    .goto Winterspring,61.9,38.4
    >>Talk to |cRXP_FRIENDLY_Storm Shadowhoof|r
    .accept 5054 >>Accept Ursius of the Shardtooth
    .target Storm Shadowhoof
step
    .goto Winterspring,61.9,38.3
    >>Talk to |cRXP_FRIENDLY_Witch Doctor Mau'ari|r
    .accept 969 >>Accept Luck Be With You
    .target Witch Doctor Mau'ari
step
    .goto Winterspring,60.9,37.6
    >>Talk to |cRXP_FRIENDLY_Umi Rumplesnicker|r
    .accept 3783 >>Accept Are We There, Yeti?
    .target Umi Rumplesnicker
step
    .goto Winterspring,60.9,32.9
    >>Storm Shadowhoof at Everlook in Winterspring wants you to kill Ursius.
    >>Kill |cRXP_ENEMY_Ursius|r
    >>|cRXP_WARN_Ursius is a level 56 ELITE.|r
    .complete 5054,1
    .mob Ursius
step
    .goto Winterspring,56.6,32.1
    >>Trull Failbane in Felwood wants you to kill 15 Raging Owlbeasts and 15 Ragged Owlbeasts.
    >>Kill |cRXP_ENEMY_Raging Owlbeast|r
    >>|cRXP_WARN_Spawns spread between roughly 51,27 and 62,36.|r
    .complete 4521,1
    .mob Raging Owlbeast
step
    .goto Winterspring,45.8,37.4
    >>Collect 10 Thick Yeti Furs for Umi Rumplesnicker in Everlook.
    >>Get |cRXP_LOOT_Thick Yeti Fur|r from |cRXP_ENEMY_Rogue Ice Thistle|r, |cRXP_ENEMY_Ice Thistle Yeti|r
    >>|cRXP_WARN_Spawns spread between roughly 28,33 and 54,46.|r
    .complete 3783,1
    .mob Rogue Ice Thistle
    .mob Ice Thistle Yeti
step
    .goto Winterspring,44.0,37.6
    >>Kill |cRXP_ENEMY_Ragged Owlbeast|r
    >>|cRXP_WARN_Spawns spread between roughly 28,34 and 54,48.|r
    .complete 4521,2
    .mob Ragged Owlbeast
step
    .goto Winterspring,31.3,45.2
    >>Talk to |cRXP_FRIENDLY_Donova Snowden|r
    .accept 5082 >>Accept Threat of the Winterfall
    >>Bring the Empty Firewater Flask to Donova Snowden in Winterspring.
    .turnin 5083 >>Turn in Winterfall Firewater
    .accept 5084 >>Accept Falling to Corruption
    .target Donova Snowden
step
    .goto Winterspring,39.4,44.7
    >>Kill |cRXP_ENEMY_Winterfall Totemic|r
    >>|cRXP_WARN_Spawns spread between roughly 29,35 and 41,44.|r
    .complete 5082,3
    .mob Winterfall Totemic
step
    .goto Winterspring,60.9,37.6
    >>Talk to |cRXP_FRIENDLY_Umi Rumplesnicker|r
    .turnin 3783 >>Turn in Are We There, Yeti?
    >>|cRXP_WARN_Reward: |r1g 44s gold
    .accept 977 >>Accept Are We There, Yeti?
    .target Umi Rumplesnicker
step
    .goto Winterspring,61.9,38.4
    >>Talk to |cRXP_FRIENDLY_Storm Shadowhoof|r
    .turnin 5054 >>Turn in Ursius of the Shardtooth
    >>|cRXP_WARN_Reward: |r1g 45s gold
    .accept 5055 >>Accept Brumeran of the Chillwind
    .target Storm Shadowhoof
step
    .goto Winterspring,62.9,70.0
    >>Collect 4 Frostmaul Shards for Witch Doctor Mau'ari in Everlook.
    >>Get |cRXP_LOOT_Frostmaul Shards|r from |cRXP_ENEMY_Frostmaul Giant|r, |cRXP_ENEMY_Frostmaul Preserver|r, |cRXP_ENEMY_Kashoch the Reaver|r, |cRXP_ENEMY_Hailspite|r, |cRXP_PICK_Frostmaul Shards|r
    >>|cRXP_WARN_Frostmaul Giant is a level 59 ELITE. Frostmaul Preserver is a level 59 ELITE. Kashoch the Reaver is a level 60 RARE ELITE. Hailspite is a level 60 ELITE. Spawns spread between roughly 58,65 and 65,71.|r
    .complete 969,1
    .mob Frostmaul Giant
    .mob Frostmaul Preserver
    .mob Kashoch the Reaver
    .mob Hailspite
step
    .goto Winterspring,62.5,57.9
    >>Storm Shadowhoof at Everlook in Winterspring wants you to kill Brumeran.
    >>Kill |cRXP_ENEMY_Brumeran|r
    >>|cRXP_WARN_Brumeran is a level 58 ELITE.|r
    .complete 5055,1
    .mob Brumeran
step
    .goto Winterspring,61.9,38.4
    >>Talk to |cRXP_FRIENDLY_Storm Shadowhoof|r
    .turnin 5055 >>Turn in Brumeran of the Chillwind
    >>|cRXP_WARN_Reward: |r1g 70s gold
    .accept 5056 >>Accept Shy-Rotam
    .target Storm Shadowhoof
step
    .goto Winterspring,61.9,38.3
    >>Talk to |cRXP_FRIENDLY_Witch Doctor Mau'ari|r
    .turnin 969 >>Turn in Luck Be With You
    >>|cRXP_WARN_Reward: |r2g 43s gold
    .target Witch Doctor Mau'ari
step
    .goto Winterspring,68,34.4
    >>Kill |cRXP_ENEMY_Winterfall Den Watcher|r
    >>|cRXP_WARN_Spawns spread between roughly 30,34 and 68,42.|r
    .complete 5082,2
    .mob Winterfall Den Watcher
step
    .goto Winterspring,58.3,12.9
    >>Talk to |cRXP_FRIENDLY_Rilan Howard|r
    .accept 97403 >>Accept Two-Headed Ravagers
    .target Rilan Howard
step
    .goto Winterspring,58.3,12.8
    >>Talk to |cRXP_FRIENDLY_Sar Browneye|r
    .accept 97264 >>Accept Shardtooth Pulling
    .target Sar Browneye
step
    .goto Winterspring,57.6,19.5
    >>Remove 12 Elder Shardtooth from nearby areas, then return to Sarna Brownhorn.
    >>Kill |cRXP_ENEMY_Elder Shardtooth|r
    >>|cRXP_WARN_Spawns spread between roughly 54,12 and 63,63.|r
    .complete 97264,1
    .mob Elder Shardtooth
step
    .goto Winterspring,58.2,19.9
    >>Kill 15 Chillwind Ravagers and return to Rilan Howard in northern Winterspring.
    >>Kill |cRXP_ENEMY_Chillwind Ravager|r
    >>|cRXP_WARN_Spawns spread between roughly 54,11 and 63,62.|r
    .complete 97403,1
    .mob Chillwind Ravager
step
    .goto Winterspring,58.3,12.9
    >>Talk to |cRXP_FRIENDLY_Rilan Howard|r
    .turnin 97403 >>Turn in Two-Headed Ravagers
    >>|cRXP_WARN_Reward: |r1g 84s gold
    .target Rilan Howard
step
    .goto Winterspring,58.3,12.8
    >>Talk to |cRXP_FRIENDLY_Sar Browneye|r
    .turnin 97264 >>Turn in Shardtooth Pulling
    >>|cRXP_WARN_Reward: |r1g 70s gold
    .target Sar Browneye
step
    .goto Winterspring,49.8,9.8
    >>Storm Shadowhoof at Everlook in Winterspring wants you to defeat Shy-Rotam.
    >>Kill |cRXP_ENEMY_Shy-Rotam|r
    >>|cRXP_WARN_Shy-Rotam is a level 60 ELITE.|r
    .complete 5056,1
    .mob Shy-Rotam
step
    .goto Felwood,34.7,52.8
    >>Talk to |cRXP_FRIENDLY_Trull Failbane|r
    .turnin 4521 >>Turn in Wild Guardians
    >>|cRXP_WARN_Reward: |r1g 80s gold
    .accept 4741 >>Accept Wild Guardians
    .target Trull Failbane
step
    .goto Felwood,34.8,52.7
    >>Talk to |cRXP_FRIENDLY_Dreka'Sur|r
    .turnin 6162 >>Turn in A Husband's Last Battle
    >>|cRXP_WARN_Reward: |r75s gold
    .target Dreka'Sur
step
    .goto Felwood,43.9,40.8
    >>Seek out and destroy 2 Entropic Beasts and 2 Entropic Horrors while exploring Shatter Scar Vale. After checking to see if the craters there are still filled with corrupt fel water, return to Taronn Redfeather in Felwood.
    >>Kill |cRXP_ENEMY_Entropic Beast|r
    >>|cRXP_WARN_Spawns spread between roughly 40,37 and 45,43.|r
    .complete 5156,1
    .mob Entropic Beast
    >>Kill |cRXP_ENEMY_Entropic Horror|r
    >>|cRXP_WARN_Spawns spread between roughly 40,37 and 45,43.|r
    .complete 5156,2
    .mob Entropic Horror
step
    .goto Felwood,60.1,8.2
    .itemcount 20741,1
    >>Right-click |cRXP_LOOT_Deadwood Ritual Totem|r (drops from Deadwood Den Watcher, Deadwood Avenger, Deadwood Shaman) to start the quest
    .use 20741
    .accept 8470 >>Accept Deadwood Ritual Totem
    >>|cRXP_WARN_Optional: random drop. The step skips itself if you do not have the item.|r
step
    .goto Felwood,60.2,5.8
    >>Click |cRXP_PICK_Deadwood Cauldron|r
    >>Search the Deadwood furbolg camp in northern Felwood for a clue.
    .turnin 5084 >>Turn in Falling to Corruption
    >>|cRXP_WARN_Reward: |r1g 8s gold
    .accept 5085 >>Accept Mystery Goo
step
    .goto Felwood,65.5,3.5
    >>Talk to |cRXP_FRIENDLY_Kernda|r
    >>Take the Deadwood Ritual Totem inside Timbermaw Hold and see if one of the furbolgs there will find a use for the item. The Timbermaw will not speak with you unless you are of Neutral reputation or greater with them.
    >>Take the Winterfall Ritual Totem inside Timbermaw Hold and see if one of the furbolgs there will find a use for the item. The Timbermaw will not speak with you unless you are of Neutral reputation or greater with them.
    .target Kernda
    .turnin 8470 >>Turn in Deadwood Ritual Totem
    >>|cRXP_WARN_Reward: |r85s gold|cRXP_WARN_ + |r|cffffffff|Hitem:13446|h[Major Healing Potion]|h|r (sells 10s)|cRXP_WARN_ + |r|cffffffff|Hitem:13444|h[Major Mana Potion]|h|r (sells 15s)|cRXP_WARN_  = about 2g 88s|r
    .isOnQuest 8470
step
    .goto Felwood,65.5,3.5
    >>Talk to |cRXP_FRIENDLY_Kernda|r
    >>Take the Deadwood Ritual Totem inside Timbermaw Hold and see if one of the furbolgs there will find a use for the item. The Timbermaw will not speak with you unless you are of Neutral reputation or greater with them.
    >>Take the Winterfall Ritual Totem inside Timbermaw Hold and see if one of the furbolgs there will find a use for the item. The Timbermaw will not speak with you unless you are of Neutral reputation or greater with them.
    .target Kernda
    .turnin 8471 >>Turn in Winterfall Ritual Totem
    >>|cRXP_WARN_Reward: |r1g 70s gold|cRXP_WARN_ + |r|cffffffff|Hitem:13446|h[Major Healing Potion]|h|r (sells 10s)|cRXP_WARN_ + |r|cffffffff|Hitem:13444|h[Major Mana Potion]|h|r (sells 15s)|cRXP_WARN_  = about 4g 75s|r
    .isOnQuest 8471
step
    .goto Winterspring,65.7,20.1
    >>Trull Failbane in Felwood wants you to hunt 13 Moontouched Owlbeasts.
    >>Kill |cRXP_ENEMY_Moontouched Owlbeast|r
    >>|cRXP_WARN_Spawns spread between roughly 58,15 and 67,62.|r
    .complete 4741,1
    .mob Moontouched Owlbeast
step
    .goto Winterspring,31.3,45.2
    >>Talk to |cRXP_FRIENDLY_Donova Snowden|r
    >>Report back to Donova Snowden with your findings.
    .turnin 5085 >>Turn in Mystery Goo
    >>|cRXP_WARN_Reward: |r1g 8s gold
    .accept 5086 >>Accept Toxic Horrors
    .target Donova Snowden
step
    .goto Felwood,34.7,52.8
    >>Talk to |cRXP_FRIENDLY_Trull Failbane|r
    .turnin 4741 >>Turn in Wild Guardians
    >>|cRXP_WARN_Reward: |r2g 11s gold
    .accept 4721 >>Accept Wild Guardians
    .target Trull Failbane
step
    .goto Felwood,49.1,26.6
    >>Collect 3 Toxic Horror Droplets for Donova Snowden in Winterspring.
    >>Get |cRXP_LOOT_Toxic Horror Droplet|r from |cRXP_ENEMY_Toxic Horror|r
    .complete 5086,1
    .mob Toxic Horror
step
    .goto Winterspring,31.3,45.2
    >>Talk to |cRXP_FRIENDLY_Donova Snowden|r
    .turnin 5086 >>Turn in Toxic Horrors
    >>|cRXP_WARN_Reward: |r1g 45s gold
    .accept 5087 >>Accept Winterfall Runners
    .target Donova Snowden
step
    .goto Winterspring,28.0,34.5
    >>Find the Winterfall Runners and stop them from delivering their shipment to Winterfall Village.
    >>Get |cRXP_LOOT_Winterfall Crate|r from |cRXP_ENEMY_Winterfall Runner|r
    .complete 5087,1
    .mob Winterfall Runner
step
    .goto Winterspring,30.9,34.9
    >>Donova Snowden in Winterspring wants you to kill 8 Winterfall Pathfinders, 8 Winterfall Den Watchers, and 8 Winterfall Totemics.
    >>Kill |cRXP_ENEMY_Winterfall Pathfinder|r
    >>|cRXP_WARN_Spawns spread between roughly 30,34 and 42,44.|r
    .complete 5082,1
    .mob Winterfall Pathfinder
step
    .goto Winterspring,31.3,45.2
    >>Talk to |cRXP_FRIENDLY_Donova Snowden|r
    .turnin 5082 >>Turn in Threat of the Winterfall
    >>|cRXP_WARN_Reward: |r1g 80s gold
    .turnin 5087 >>Turn in Winterfall Runners
    >>|cRXP_WARN_Reward: |r1g 57s gold
    .accept 5121 >>Accept High Chief Winterfall
    .target Donova Snowden
step
    .goto Winterspring,64.8,20.8
    >>Trull Failbane in Felwood wants you to hunt 10 Berserk Owlbeasts in Winterspring.
    >>Kill |cRXP_ENEMY_Berserk Owlbeast|r
    >>|cRXP_WARN_Spawns spread between roughly 58,16 and 67,64.|r
    .complete 4721,1
    .mob Berserk Owlbeast
step
    .goto Winterspring,69.6,38.3
    >>Donova Snowden in Winterspring wants you to defeat High Chief Winterfall.
    >>Kill |cRXP_ENEMY_High Chief Winterfall|r
    >>|cRXP_WARN_High Chief Winterfall is a level 59 ELITE.|r
    .complete 5121,1
    .mob High Chief Winterfall
step
    .goto Winterspring,69.6,38.3
    >>Right-click |cRXP_LOOT_Crudely-written Log|r (drops from High Chief Winterfall) to start the quest
    .use 12842
    .accept 5123 >>Accept The Final Piece
step
    .goto Winterspring,68.8,41.6
    >>Collect 2 Pristine Yeti Horns for Umi Rumplesnicker in Everlook.
    >>Get |cRXP_LOOT_Pristine Yeti Horn|r from |cRXP_ENEMY_Ice Thistle Matriarch|r, |cRXP_ENEMY_Ice Thistle Patriarch|r
    >>|cRXP_WARN_Spawns spread between roughly 64,37 and 71,43.|r
    .complete 977,1
    .mob Ice Thistle Matriarch
    .mob Ice Thistle Patriarch
step
    .goto Winterspring,61.9,38.4
    >>Talk to |cRXP_FRIENDLY_Storm Shadowhoof|r
    .turnin 5056 >>Turn in Shy-Rotam
    >>|cRXP_WARN_Reward: |rpick |cff1eff00|Hitem:15783|h[Beasthunter Dagger]|h|r (sells 4g 32s)|cRXP_WARN_  = about 4g 32s|r
    .target Storm Shadowhoof
step
    .goto Winterspring,60.9,37.6
    >>Talk to |cRXP_FRIENDLY_Umi Rumplesnicker|r
    .turnin 977 >>Turn in Are We There, Yeti?
    >>|cRXP_WARN_Reward: |r1g 69s gold
    .target Umi Rumplesnicker
step
    .goto Winterspring,31.3,45.2
    >>Talk to |cRXP_FRIENDLY_Donova Snowden|r
    .turnin 5121 >>Turn in High Chief Winterfall
    >>|cRXP_WARN_Reward: |rpick |cff1eff00|Hitem:15787|h[Willow Band Hauberk]|h|r (sells 2g 25s)|cRXP_WARN_  = about 2g 25s|r
    >>Bring the Crudely-written Log to Donova Snowden in Winterspring.
    .turnin 5123 >>Turn in The Final Piece
    .accept 5128 >>Accept Words of the High Chief
    .target Donova Snowden
step
    .goto Felwood,34.7,52.8
    >>Talk to |cRXP_FRIENDLY_Trull Failbane|r
    .turnin 4721 >>Turn in Wild Guardians
    >>|cRXP_WARN_Reward: |r2g 70s gold
    .target Trull Failbane
step
    .goto Felwood,35.2,59.8
    >>Take the Empty Canteen to the Moon Well in the center of Jaedenar and fill it before returning to Greta Mosshoof in Felwood.
    >>Get |cRXP_LOOT_Corrupt Moonwell Water|r from |cRXP_PICK_Corrupt Jaedenar Moonwell|r
    .complete 5157,1
step
    .goto Felwood,46.4,77.2
    >>Bring 8 Putrescent Bear Organs and 10 Putrescent Wolf Organs to Kelek Skykeeper.
    >>Get |cRXP_LOOT_Putrescent Bear Organs|r from |cRXP_ENEMY_Angerclaw Bear|r, |cRXP_ENEMY_Angerclaw Grizzly|r, |cRXP_ENEMY_Angerclaw Mauler|r
    >>|cRXP_WARN_Spawns spread between roughly 37,70 and 58,89.|r
    .complete 86577,1
    .mob Angerclaw Bear
    .mob Angerclaw Grizzly
    .mob Angerclaw Mauler
step
    .goto Felwood,50.9,81.6
    >>Talk to |cRXP_FRIENDLY_Taronn Redfeather|r
    .turnin 5156 >>Turn in Verifying the Corruption
    >>|cRXP_WARN_Reward: |r2g 14s gold
    .target Taronn Redfeather
step
    .goto Felwood,51.1,81.8
    >>Talk to |cRXP_FRIENDLY_Kelek Skykeeper|r
    .turnin 86577 >>Turn in A Sampling of Putrescence
    >>|cRXP_WARN_Reward: |r1g 67s gold
    >>Take the Crudely-written Log to Kelek Skykeeper in southern Felwood.
    .turnin 5128 >>Turn in Words of the High Chief
    >>|cRXP_WARN_Reward: |r1g 84s gold
    .target Kelek Skykeeper
step
    .goto Felwood,51.2,82.1
    >>Talk to |cRXP_FRIENDLY_Greta Mosshoof|r
    .turnin 5157 >>Turn in Collection of the Corrupt Water
    >>|cRXP_WARN_Reward: |r76s gold
    .target Greta Mosshoof
]])
