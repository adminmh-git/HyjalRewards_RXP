-- Gold 60 > Azshara  (local build, test version, 0.8.0)
-- Gold routes for level 60 Horde characters: paying quests of the zone in walking order.
-- Quest gold: warcraftdb (Forever build 1.60.1, after the Nov 10 gold hotfix). Sell prices: Forever client
-- ItemSparse. NPCs, spawns and chains: QuestieDB Forever 1.1.4. Not played in game yet.
--
--   Azshara - route: 22 quests, about 24g 24s
local _, ns = ...
if not ns.enabled then return end
local GROUP = ns.GOLD

-------------------------------------------------------------------------------
-- Azshara - route
-------------------------------------------------------------------------------
RXPGuides.RegisterGuide(GROUP, [[
#forever
#version 1
<< Horde
#subgroup Azshara
#name Azshara - route (~24g)

step
    .goto Azshara,22.6,51.4
    >>|cRXP_WARN_Gold route: 22 quests, about 24g 24s (16g 78s quest gold + 7g 46s from selling rewards). Valormok (flight point) is the hub. One short trip to Orgrimmar for the Sin'dorei chain.|r
    >>Talk to |cRXP_FRIENDLY_Jediga|r
    .accept 3517 >>Accept Stealing Knowledge
    .target Jediga
step
    .goto Azshara,22.5,51.8
    >>Talk to |cRXP_FRIENDLY_Izvi Gildfizz|r
    .accept 91569 >>Accept Blue Gold
    .accept 91568 >>Accept Long Walks on the Beach
    .target Izvi Gildfizz
step
    .goto Azshara,21.8,52.1
    >>Talk to |cRXP_FRIENDLY_Kurll|r
    .accept 91611 >>Accept Deadliest Catch
    .accept 91488 >>Accept Home on the Range
    .target Kurll
step
    .goto Azshara,42,38.9
    >>Talk to |cRXP_FRIENDLY_Ekkal|r
    .accept 86746 >>Accept The Legashi Threat
    .target Ekkal
step
    .goto Azshara,53.5,21.8
    >>Talk to |cRXP_FRIENDLY_Kim'jael|r
    .accept 3601 >>Accept Kim'jael Indeed!
    .target Kim'jael
step
    .goto Azshara,57,28.4
    >>Search the Thalassian Base Camp for Kim'jael's Compass, Scope, Stuffed Chicken and Wizzlegoober, then return them to him in Azshara.
    >>Get |cRXP_LOOT_Kim'Jael's Compass|r from |cRXP_PICK_Kim'jael's Equipment|r
    >>|cRXP_WARN_Spawns spread between roughly 56,23 and 59,30.|r
    .complete 3601,1
    >>Get |cRXP_LOOT_Kim'Jael's Scope|r from |cRXP_PICK_Kim'jael's Equipment|r
    >>|cRXP_WARN_Spawns spread between roughly 56,23 and 59,30.|r
    .complete 3601,2
    >>Get |cRXP_LOOT_Kim'Jael's Stuffed Chicken|r from |cRXP_PICK_Kim'jael's Equipment|r
    >>|cRXP_WARN_Spawns spread between roughly 56,23 and 59,30.|r
    .complete 3601,3
    >>Get |cRXP_LOOT_Kim'Jael's Wizzlegoober|r from |cRXP_PICK_Kim'jael's Equipment|r
    >>|cRXP_WARN_Spawns spread between roughly 56,23 and 59,30.|r
    .complete 3601,4
step
    .goto Azshara,53.5,21.8
    >>Talk to |cRXP_FRIENDLY_Kim'jael|r
    .turnin 3601 >>Turn in Kim'jael Indeed!
    >>|cRXP_WARN_Reward: |r8s gold|cRXP_WARN_ + |r|cffffffff|Hitem:10830|h[M73 Frag Grenade]|h|r (sells 7s)|cRXP_WARN_  = about 30s|r
    .accept 5534 >>Accept Kim'jael's "Missing" Equipment
    .target Kim'jael
step
    .goto Azshara,63.0,21.4
    >>Talk to |cRXP_FRIENDLY_Korsa|r
    .accept 86792 >>Accept Thinning Their Forces
    .target Korsa
step
    .goto Azshara,65.7,18.8
    >>Kill |cRXP_ENEMY_Legashi Soulstealer|r
    >>|cRXP_WARN_Spawns spread between roughly 60,13 and 69,24.|r
    .complete 86792,2
    .mob Legashi Soulstealer
step
    .goto Azshara,66.3,19.4
    >>Kill 6 Legashi Hellraisers, 4 Legashi Soulstealers, and 2 Legashi Blackguards for Korsa outside Legashi Stronghold.
    >>Kill |cRXP_ENEMY_Legashi Hellraiser|r
    >>|cRXP_WARN_Spawns spread between roughly 60,13 and 69,24.|r
    .complete 86792,1
    .mob Legashi Hellraiser
step
    .goto Azshara,67.0,18.4
    >>Kill |cRXP_ENEMY_Legashi Hellcaller|r
    >>|cRXP_WARN_Spawns spread between roughly 50,16 and 68,26.|r
    .complete 86746,3
    .mob Legashi Hellcaller
step
    .goto Azshara,66.4,16.8
    >>Kill |cRXP_ENEMY_Legashi Rogue|r
    >>|cRXP_WARN_Spawns spread between roughly 50,15 and 66,26.|r
    .complete 86746,2
    .mob Legashi Rogue
step
    .goto Azshara,66.6,14.6
    >>Talk to |cRXP_FRIENDLY_Graal|r
    .accept 86796 >>Accept Later, Satyr
    .target Graal
step
    .goto Azshara,63.9,17.1
    >>Kill |cRXP_ENEMY_Legashi Blackguard|r
    >>|cRXP_WARN_Spawns spread between roughly 62,13 and 69,21.|r
    .complete 86792,3
    .mob Legashi Blackguard
step
    .goto Azshara,63.0,21.4
    >>Talk to |cRXP_FRIENDLY_Korsa|r
    .turnin 86792 >>Turn in Thinning Their Forces
    >>|cRXP_WARN_Reward: |r1g 37s gold
    >>Help Graal break out of Legashi Stronghold, then inform Korsa outside Legashi Stronghold.
    .turnin 86796 >>Turn in Later, Satyr
    >>|cRXP_WARN_Reward: |r60s gold
    .target Korsa
step
    .goto Azshara,62.6,24.4
    >>Kill 5 Legashi Satyr, 5 Legashi Rogues, and 5 Legashi Hellcallers for Ekkal at the Ruins of Eldarth.
    >>Kill |cRXP_ENEMY_Legashi Satyr|r
    >>|cRXP_WARN_Spawns spread between roughly 51,15 and 67,26.|r
    .complete 86746,1
    .mob Legashi Satyr
step
    .goto Azshara,66.4,28.9
    >>Bring a Mana-Siphoning Wand to Izvi Gildfizz at Valormok.
    >>Get |cRXP_LOOT_Mana-Siphoning Wand|r from |cRXP_ENEMY_Blood Elf Arcanist|r, |cRXP_ENEMY_Evin Schmidtt|r, |cRXP_FRIENDLY_Lumina Windsinger|r
    >>|cRXP_WARN_Spawns spread between roughly 64,24 and 71,31.|r
    .complete 91569,1
    .mob Blood Elf Arcanist
    .mob Evin Schmidtt
step
    .goto Azshara,47.4,51.0
    >>Dig up 10 Highborne Treasure Fragments with the Treasure Trowel 3000 for Izvi Glidfizz in Valormok.
    >>Get |cRXP_LOOT_Highborne Treasure Fragment|r from |cRXP_ENEMY_Makrinni Burrower|r, |cRXP_PICK_Loose Sand|r
    >>|cRXP_WARN_Spawns spread between roughly 43,41 and 49,64.|r
    .complete 91568,1
    .mob Makrinni Burrower
step
    .goto Azshara,40.5,52.1
    >>Find Some Rune that the naga have in their possession in the Ruins of Eldarath and return it to Kim'jael in Azshara.
    >>Get |cRXP_LOOT_Some Rune|r from |cRXP_ENEMY_Spitelash Siren|r, |cRXP_ENEMY_Spitelash Myrmidon|r, |cRXP_ENEMY_Spitelash Battlemaster|r, |cRXP_ENEMY_Spitelash Enchantress|r
    >>|cRXP_WARN_Spawns spread between roughly 34,39 and 50,66.|r
    .complete 5534,1
    .mob Spitelash Siren
    .mob Spitelash Myrmidon
    .mob Spitelash Battlemaster
    .mob Spitelash Enchantress
step
    .goto Azshara,36.2,52.6
    >>Get |cRXP_LOOT_Tablet of Markri|r from |cRXP_PICK_Tablet of Markri|r
    >>|cRXP_WARN_Spawns spread between roughly 34,45 and 40,64.|r
    .complete 3517,3
step
    .goto Azshara,35.6,55.9
    >>Get |cRXP_LOOT_Tablet of Sael'hai|r from |cRXP_PICK_Tablet of Sael'hai|r
    >>|cRXP_WARN_Spawns spread between roughly 35,47 and 41,65.|r
    .complete 3517,4
step
    .goto Azshara,36,56.9
    >>Get |cRXP_LOOT_Tablet of Jin'yael|r from |cRXP_PICK_Tablet of Jin'yael|r
    >>|cRXP_WARN_Spawns spread between roughly 34,49 and 43,64.|r
    .complete 3517,2
step
    .goto Azshara,34.3,55.2
    >>Find the Tablet of Beth'Amara, the Tablet of Jin'yael, the Tablet of Markri, and the Tablet of Sael'hai before returning to Jediga in Azshara.
    >>Get |cRXP_LOOT_Tablet of Beth'Amara|r from |cRXP_PICK_Tablet of Beth'Amara|r
    >>|cRXP_WARN_Spawns spread between roughly 34,48 and 39,64.|r
    .complete 3517,1
step
    .goto Azshara,20.5,56.5
    >>Bring 5 Mosshoof Hides to Kurll at Valormok in Azshara.
    >>Get |cRXP_LOOT_Mosshoof Hide|r from |cRXP_ENEMY_Mosshoof Runner|r, |cRXP_ENEMY_Mosshoof Stag|r, |cRXP_ENEMY_Mosshoof Courser|r
    >>|cRXP_WARN_Spawns spread between roughly 12,46 and 23,75.|r
    .complete 91488,1
    .mob Mosshoof Runner
    .mob Mosshoof Stag
    .mob Mosshoof Courser
step
    .goto Azshara,22.5,51.8
    >>Talk to |cRXP_FRIENDLY_Izvi Gildfizz|r
    .turnin 91569 >>Turn in Blue Gold
    >>|cRXP_WARN_Reward: |r83s gold
    .accept 91685 >>Accept Ley of the Land
    .turnin 91568 >>Turn in Long Walks on the Beach
    >>|cRXP_WARN_Reward: |r97s gold
    .target Izvi Gildfizz
step
    .goto Azshara,22.6,51.4
    >>Talk to |cRXP_FRIENDLY_Jediga|r
    .turnin 3517 >>Turn in Stealing Knowledge
    >>|cRXP_WARN_Reward: |r1g 2s gold
    .accept 3541 >>Accept Delivery to Jes'rimon
    .accept 3561 >>Accept Delivery to Archmage Xylem
    .target Jediga
step
    .goto Azshara,21.8,52.1
    >>Talk to |cRXP_FRIENDLY_Kurll|r
    .turnin 91488 >>Turn in Home on the Range
    >>|cRXP_WARN_Reward: |r66s gold
    .accept 91608 >>Accept Gettin' Buzzed
    .target Kurll
step
    .goto Azshara,17.8,54.9
    >>Gather 5 Wild Honey from Wasp Nests using Kurll's Pellet Gun.
    >>Get |cRXP_LOOT_Wild Honey|r from |cRXP_ENEMY_Honey Wasp|r
    >>|cRXP_WARN_Spawns spread between roughly 15,49 and 23,60.|r
    .complete 91608,1
    .mob Honey Wasp
step
    .goto Azshara,11.4,78.2
    >>Talk to |cRXP_FRIENDLY_Loh'atu|r
    .accept 5536 >>Accept A Land Filled with Hatred
    .accept 5535 >>Accept Spiritual Unrest
    .target Loh'atu
step
    .goto Azshara,16.6,69.4
    >>Destroy 6 Highborne Apparitions and 6 Highborne Lichlings before returning to Loh'atu in Azshara.
    >>Kill |cRXP_ENEMY_Highborne Apparition|r
    >>|cRXP_WARN_Spawns spread between roughly 13,65 and 17,73.|r
    .complete 5535,1
    .mob Highborne Apparition
step
    .goto Azshara,19.4,61.8
    >>Kill |cRXP_ENEMY_Haldarr Trickster|r
    .complete 5536,2
    .mob Haldarr Trickster
step
    .goto Azshara,20.5,61.2
    >>Kill |cRXP_ENEMY_Haldarr Felsworn|r
    .complete 5536,3
    .mob Haldarr Felsworn
step
    .goto Azshara,20.4,63.7
    >>Kill 6 Haldarr Satyr, 2 Haldarr Tricksters, 2 Haldarr Felsworn and then return to Loh'atu on the border of Ashenvale.
    >>Kill |cRXP_ENEMY_Haldarr Satyr|r
    .complete 5536,1
    .mob Haldarr Satyr
step
    .goto Azshara,16.7,70.8
    >>Kill |cRXP_ENEMY_Highborne Lichling|r
    >>|cRXP_WARN_Spawns spread between roughly 13,66 and 17,73.|r
    .complete 5535,2
    .mob Highborne Lichling
step
    .goto Azshara,11.4,78.2
    >>Talk to |cRXP_FRIENDLY_Loh'atu|r
    .turnin 5536 >>Turn in A Land Filled with Hatred
    >>|cRXP_WARN_Reward: |r70s gold
    .turnin 5535 >>Turn in Spiritual Unrest
    >>|cRXP_WARN_Reward: |r50s gold
    .target Loh'atu
step
    .goto Azshara,39.3,80.9
    >>Use the Mana-Siphoning Wand on the Leyline Rift in Lake Mennar and bring the Tear of Mennar to Izvi Gildfizz.
    >>Get |cRXP_LOOT_Tear of Mennar|r from |cRXP_ENEMY_Celegosa|r
    >>|cRXP_WARN_Celegosa is a level 54 ELITE. Spawns spread between roughly 37,75 and 42,84.|r
    .complete 91685,1
    .mob Celegosa
step
    .goto Azshara,79.6,91.5
    >>Bring a Mammoth Shark Steak to Kurll at Valormok.
    >>Get |cRXP_LOOT_Mammoth Shark Steak|r from |cRXP_ENEMY_Mammoth Shark|r, |cRXP_ENEMY_Ravenous Shark|r
    >>|cRXP_WARN_Mammoth Shark is a level 54 ELITE. Ravenous Shark is a level 63 ELITE. Spawns spread between roughly 61,5 and 81,94.|r
    .complete 91611,1
    .mob Mammoth Shark
    .mob Ravenous Shark
step
    .goto Orgrimmar,75.2,34.2
    >>Talk to |cRXP_FRIENDLY_Belgrom Rockmaul|r
    .accept 3504 >>Accept Betrayed
    .target Belgrom Rockmaul
step
    .goto Orgrimmar,55.5,34.1
    >>Talk to |cRXP_FRIENDLY_Jes'rimon|r
    >>Bring the Tablet of Jin'yael to Jes'rimon in Orgrimmar.
    .turnin 3541 >>Turn in Delivery to Jes'rimon
    .accept 3563 >>Accept Jes'rimon's Payment to Jediga
    .target Jes'rimon
step
    .goto Azshara,22.3,51.5
    >>Talk to |cRXP_FRIENDLY_Ag'tor Bloodfist|r
    >>Deliver the Sealed Letter to Ag'tor Bloodfist in Azshara.
    .turnin 3504 >>Turn in Betrayed
    .accept 3505 >>Accept Betrayed
    .target Ag'tor Bloodfist
step
    .goto Azshara,29.2,40.2
    >>Talk to |cRXP_FRIENDLY_Archmage Xylem|r
    >>Bring the Tablet of Sael'hai to Archmage Xylem in Azshara.
    .turnin 3561 >>Turn in Delivery to Archmage Xylem
    .accept 3565 >>Accept Xylem's Payment to Jediga
    .target Archmage Xylem
step
    .goto Azshara,53.5,21.8
    >>Talk to |cRXP_FRIENDLY_Kim'jael|r
    .turnin 5534 >>Turn in Kim'jael's "Missing" Equipment
    >>|cRXP_WARN_Reward: |r1g 60s gold
    .target Kim'jael
step
    .goto Azshara,55.9,26.2
    >>Kill 10 Blood Elf Reclaimers, and 10 Blood Elf Surveyors before seeking out Magus Rimtori's camp. Once you've found it, look for something that might be important to her that can be used to draw her into a fight.
    >>Kill |cRXP_ENEMY_Blood Elf Reclaimer|r
    .complete 3505,1
    .mob Blood Elf Reclaimer
step
    .goto Azshara,58.8,28.5
    >>Kill |cRXP_ENEMY_Blood Elf Surveyor|r
    .complete 3505,2
    .mob Blood Elf Surveyor
step
    .goto Azshara,59.5,31.3
    >>Click |cRXP_PICK_Kaldorei Tome of Summoning|r
    .turnin 3505 >>Turn in Betrayed
    >>|cRXP_WARN_Reward: |r83s gold
step
    .goto Azshara,59.5,31.2
    >>Talk to |cRXP_FRIENDLY_Sin'dorei Tome of Summoning|r
    .accept 91497 >>Accept Seals of the Sin'dorei
    .target Sin'dorei Tome of Summoning
step
    .goto Azshara,54.9,26.6
    >>Get |cRXP_LOOT_Seal of the Warrior|r from |cRXP_ENEMY_Magister Hawkhelm|r
    .complete 91497,2
    .mob Magister Hawkhelm
step
    .goto Azshara,65.2,27.9
    >>Bring the Seal of the Warden, Seal of the Warrior, and Seal of the Ranger to the Sin'dorei Tome of Summoning.
    >>Get |cRXP_LOOT_Seal of the Warden|r from |cRXP_ENEMY_Lieutenant Suncrest|r
    .complete 91497,1
    .mob Lieutenant Suncrest
step
    .goto Azshara,68.6,30.5
    >>Get |cRXP_LOOT_Seal of the Ranger|r from |cRXP_ENEMY_Ranger Lydrea|r, |cRXP_ENEMY_Skyborne Test|r
    .complete 91497,3
    .mob Ranger Lydrea
    .mob Skyborne Test
step
    .goto Azshara,59.5,31.2
    >>Talk to |cRXP_FRIENDLY_Sin'dorei Tome of Summoning|r
    .turnin 91497 >>Turn in Seals of the Sin'dorei
    >>|cRXP_WARN_Reward: |r1g 11s gold
    .accept 91500 >>Accept An Explosive Gambit
    .target Sin'dorei Tome of Summoning
step
    .goto Azshara,59.5,31.4
    >>Break the Seals of the Sin'dorei, then bring Magus Rimtori's head to Ag'tor Bloodfist in Valormok.
    >>Get |cRXP_LOOT_Head of Magus Rimtori|r from |cRXP_ENEMY_Magus Rimtori|r
    .complete 91500,1
    .mob Magus Rimtori
step
    .goto Azshara,42,38.9
    >>Talk to |cRXP_FRIENDLY_Ekkal|r
    .turnin 86746 >>Turn in The Legashi Threat
    >>|cRXP_WARN_Reward: |r1g 39s gold
    .target Ekkal
step
    .goto Azshara,22.6,51.4
    >>Talk to |cRXP_FRIENDLY_Jediga|r
    >>Deliver Xylem's Note to Jediga in Azshara.
    .turnin 3565 >>Turn in Xylem's Payment to Jediga
    >>|cRXP_WARN_Reward: |r96s gold
    >>Deliver Jes'rimon's Note to Jediga in Azshara.
    .turnin 3563 >>Turn in Jes'rimon's Payment to Jediga
    >>|cRXP_WARN_Reward: |r1g 47s gold
    .target Jediga
step
    .goto Azshara,22.3,51.5
    >>Talk to |cRXP_FRIENDLY_Ag'tor Bloodfist|r
    .turnin 91500 >>Turn in An Explosive Gambit
    >>|cRXP_WARN_Reward: |r99s gold
    .target Ag'tor Bloodfist
step
    .goto Azshara,22.5,51.8
    >>Talk to |cRXP_FRIENDLY_Izvi Gildfizz|r
    .turnin 91685 >>Turn in Ley of the Land
    >>|cRXP_WARN_Reward: |r1g 65s gold|cRXP_WARN_ + |rpick |cff1eff00|Hitem:260172|h[Assassin's Dagger]|h|r (sells 3g 53s)|cRXP_WARN_  = about 5g 18s|r
    .target Izvi Gildfizz
step
    .goto Azshara,21.8,52.1
    >>Talk to |cRXP_FRIENDLY_Kurll|r
    .turnin 91608 >>Turn in Gettin' Buzzed
    >>|cRXP_WARN_Reward: |r|cff1eff00|Hitem:290333|h[Berdun's Trusty Rifle]|h|r (sells 1g 10s)|cRXP_WARN_ + |r|cffffffff|Hitem:250999|h[Recipe: Potion of Beast Slaying]|h|r (sells 25s)|cRXP_WARN_ + |r|cffffffff|Hitem:250955|h[Potion of Beast Slaying]|h|r (sells 0)|cRXP_WARN_  = about 1g 58s|r
    .turnin 91611 >>Turn in Deadliest Catch
    >>|cRXP_WARN_Reward: |rpick |cff0070dd|Hitem:260210|h[A Bigger Shield]|h|r (sells 2g 11s)|cRXP_WARN_  = about 2g 11s|r
    .target Kurll
]])
