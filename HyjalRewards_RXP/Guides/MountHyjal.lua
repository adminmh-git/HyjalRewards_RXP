-- Quests > Mount Hyjal  (local build, test version, 0.7.0)
-- Quest IDs, NPCs and coordinates come from QuestieDB Forever, rewards from Wowhead Forever
-- and outof.games. Not played in game yet. Spots the data doesn't have are marked in the step text.
--
--   1) Top of the Post - Hyjal Postal Satchel + Clasp
--   2) Head Scratcher - Nature's Cull / Elderwild Construction Hammer
--   3) Work Well Done - Horn of Ve'han / Hermit's Pauldron
--   4) The Dying Ancients - Sunderbark Vigil
--   5) Return to Jereman - Jereman's Bauble
--   6) Bait the Beast - Chimaera Wing Cape
local _, ns = ...
if not ns.enabled then return end
local GROUP = ns.GROUP

-------------------------------------------------------------------------------
-- Mount Hyjal > 1) Top of the Post - Hyjal Postal Satchel + Clasp
-------------------------------------------------------------------------------
RXPGuides.RegisterGuide(GROUP, [[
#forever
#version 2
<< Horde
#subgroup Mount Hyjal
#name 1) Top of the Post - Hyjal Postal Satchel + Clasp
#next 2) Head Scratcher - Nature's Cull / Elderwild Construction Hammer

step
    .goto Mount Hyjal,70.9,51.5
    >>Go up to the Summit of Eternity camp and talk to |cRXP_FRIENDLY_Sebelia|r (innkeeper)
    >>|cRXP_WARN_Chain reward: |r|cRXP_LOOT_|Hitem:260307|h[Hyjal Postal Satchel]|h|r|cRXP_WARN_ (18-slot bag) + |r|cff1eff00|Hitem:260308|h[Hyjal Postal Clasp]|h|r|cRXP_WARN_ (trinket, +5% run and swim speed)|r
    .accept 93197 >>Accept Mending Communications
    .target Sebelia
step
    .goto Mount Hyjal,68.7,46.8
    >>Talk to |cRXP_FRIENDLY_Fayran Elthas|r and fly to Everlook (via Bluebell in the Tainted Foothills)
    .fly Everlook >>Fly to Everlook
    .target Fayran Elthas
step
    .goto Winterspring,61.4,38.8
    >>Talk to |cRXP_FRIENDLY_Innkeeper Vizzie|r
    .turnin 93197 >>Turn in Mending Communications
    .accept 93406 >>Accept Unfrozen Deliveries
    .target Innkeeper Vizzie
step
    .goto Winterspring,61.9,38.2
    >>Talk to |cRXP_FRIENDLY_Umaron Stragarelm|r right next to the inn
    >>|cRXP_WARN_Halt the Hail is an ELITE quest (Hailspite, level 60 giant). Reward: |r|cff1eff00|Hitem:281279|h[Hailgiant's Fists]|h|r|cRXP_WARN_ (plate gloves, +12 Str, +14 Sta).|r
    .accept 97490 >>Accept Halt the Hail
    .target Umaron Stragarelm
step
    .goto Winterspring,66.5,40.5
    >>Kill |cRXP_ENEMY_Ice Thistle Yetis|r, |cRXP_ENEMY_Matriarchs|r and |cRXP_ENEMY_Patriarchs|r east of Everlook for 4 |cRXP_LOOT_Missing Mail|r
    >>|cRXP_WARN_The quest text says "hills north of Everlook", but the drop data points to the Ice Thistle yetis east of town (Rogue Ice Thistles further west drop it too).|r
    .complete 93406,1
    .mob Ice Thistle Yeti
    .mob Ice Thistle Matriarch
    .mob Ice Thistle Patriarch
step
    .isOnQuest 97490
    .goto Winterspring,64.8,52.4
    >>Find |cRXP_ENEMY_Hailspite|r (elite giant) in the hills south of Everlook. He wanders between roughly 60,38 and 68,60. Kill him and loot the |cRXP_LOOT_Hailspite Frostmoss|r.
    >>|cRXP_WARN_If he's too much solo, skip this step and the next one, or bring a friend.|r
    .complete 97490,1
    .mob Hailspite
step
    .isQuestComplete 97490
    .goto Winterspring,61.9,38.2
    >>Talk to |cRXP_FRIENDLY_Umaron Stragarelm|r and pick |cff1eff00|Hitem:281279|h[Hailgiant's Fists]|h|r (plate)
    .turnin 97490 >>Turn in Halt the Hail
    .target Umaron Stragarelm
step
    .goto Winterspring,61.4,38.8
    >>Talk to |cRXP_FRIENDLY_Innkeeper Vizzie|r
    .turnin 93406 >>Turn in Unfrozen Deliveries
    .accept 93269 >>Accept Top of the Post
    .target Innkeeper Vizzie
step
    .goto Mount Hyjal,70.9,51.5
    >>Fly back to Mount Hyjal (Everlook > Tainted Foothills > Summit of Eternity) and talk to |cRXP_FRIENDLY_Sebelia|r
    >>|cRXP_WARN_Reward: |r|cRXP_LOOT_|Hitem:260307|h[Hyjal Postal Satchel]|h|r|cRXP_WARN_ + |r|cff1eff00|Hitem:260308|h[Hyjal Postal Clasp]|h|r|cRXP_WARN_ (both given)|r
    .turnin 93269 >>Turn in Top of the Post
    .target Sebelia
]])

-------------------------------------------------------------------------------
-- Mount Hyjal > 2) Head Scratcher - Nature's Cull / Elderwild Construction Hammer
--    Feathers in Flight unlocks Head Scratcher (ELITE).
-------------------------------------------------------------------------------
RXPGuides.RegisterGuide(GROUP, [[
#forever
#version 2
<< Horde
#subgroup Mount Hyjal
#name 2) Head Scratcher - Nature's Cull / Elderwild Construction Hammer
#next 3) Work Well Done - Horn of Ve'han / Hermit's Pauldron

step
    .goto Mount Hyjal,13.8,54.8
    >>Talk to |cRXP_FRIENDLY_Zet'gan|r
    >>|cRXP_WARN_Chain reward:|r |cff0070dd|Hitem:281588|h[Nature's Cull]|h|r / |cff0070dd|Hitem:281586|h[Elderwild Construction Hammer]|h|r
    .accept 92609 >>Accept Feathers in Flight
    .target Zet'gan
step
    >>Gather 9 Hyjal Owl Feathers for Zet'gan.
    >>Get |cRXP_LOOT_Hyjal Owl Feather|r from |cRXP_ENEMY_Hyjal Owl|r, |cRXP_ENEMY_Tainted Hyjal Owl|r
    >>|cRXP_WARN_The quest data has no spawn points for this.|r
    .complete 92609,1
    .mob Hyjal Owl
    .mob Tainted Hyjal Owl
step
    .goto Mount Hyjal,13.8,54.8
    >>Talk to |cRXP_FRIENDLY_Zet'gan|r
    .turnin 92609 >>Turn in Feathers in Flight
    .accept 92446 >>Accept Head Scratcher
    .target Zet'gan
    >>|cRXP_WARN_Head Scratcher is an ELITE quest (level 60).|r
step
    .goto Mount Hyjal,34.9,71.4
    >>Go into the woods to the south. Use the |cRXP_LOOT_Rabbit Carcass|r to lure out |cRXP_ENEMY_Head Scratcher|r, kill him and loot his claws.
    >>|cRXP_WARN_His spawn points spread across the woods between roughly 24,67 and 37,78.|r
    .use 251780
    .complete 92446,1
    .mob Head Scratcher
step
    .goto Mount Hyjal,13.8,54.8
    >>Back to |cRXP_FRIENDLY_Zet'gan|r. Choose one: |cff0070dd|Hitem:281588|h[Nature's Cull]|h|r (two-hand polearm), |cff0070dd|Hitem:281586|h[Elderwild Construction Hammer]|h|r (spell power mace) or |cff0070dd|Hitem:281587|h[Greatflank Flayer]|h|r (one-hand sword).
    .turnin 92446 >>Turn in Head Scratcher
    .target Zet'gan
]])

-------------------------------------------------------------------------------
-- Mount Hyjal > 3) Work Well Done - Horn of Ve'han / Hermit's Pauldron
--    The Hyjal storyline from The Dying God (Velician) to Work Well Done. Steps you already did tick
--    themselves off. Paying Back the Pact and Ve'han's Fall are ELITE quests.
-------------------------------------------------------------------------------
RXPGuides.RegisterGuide(GROUP, [[
#forever
#version 2
<< Horde
#subgroup Mount Hyjal
#name 3) Work Well Done - Horn of Ve'han / Hermit's Pauldron
#next 4) The Dying Ancients - Sunderbark Vigil

step
    .goto Mount Hyjal,36.7,78.2
    >>Talk to |cRXP_FRIENDLY_Velician|r
    >>|cRXP_WARN_Chain reward:|r |cff0070dd|Hitem:275736|h[Horn of Ve'han]|h|r / |cff0070dd|Hitem:275737|h[Hermit's Pauldron]|h|r
    .accept 96321 >>Accept The Dying God
    .target Velician
step
    .goto Mount Hyjal,48.3,85.7
    >>Talk to |cRXP_FRIENDLY_Curious Crow|r
    >>Find someone on Mount Hyjal who may be interested in the Faintly Glowing Staff.
    .turnin 96321 >>Turn in The Dying God
    .accept 96131 >>Accept An Oldstone But An Old Friend
    .target Curious Crow
step
    .goto Mount Hyjal,73.3,81.9
    >>Talk to |cRXP_FRIENDLY_Ketharas|r
    >>Take the Faintly Glowing Branch to Ketharas.
    .turnin 96131 >>Turn in An Oldstone But An Old Friend
    .accept 92612 >>Accept Aid from Moonglade
    .target Ketharas
step
    .goto Moonglade,56.2,30.6
    >>Talk to |cRXP_FRIENDLY_Dendrite Starblaze|r
    >>Travel to Nighthaven, in Moonglade, and ask Dendrite Starblaze for assistance on Ketharas' behalf.
    .turnin 92612 >>Turn in Aid from Moonglade
    .accept 96209 >>Accept The Ancient, Orokai
    .target Dendrite Starblaze
step
    .goto Moonglade,41.5,43.6
    >>Talk to |cRXP_FRIENDLY_Orokai|r
    >>Seek out Orokai in Moonglade.
    .turnin 96209 >>Turn in The Ancient, Orokai
    .accept 95006 >>Accept Stolen Power
    .target Orokai
step
    .goto Moonglade,56.2,30.6
    >>Talk to |cRXP_FRIENDLY_Dendrite Starblaze|r
    >>Speak with Orokai when you are ready to see what he learned from the Faintly Glowing Branch.
    .turnin 95006 >>Turn in Stolen Power
    .accept 93773 >>Accept The Pact
    .target Dendrite Starblaze
step
    .goto Mount Hyjal,73.3,81.9
    >>Talk to |cRXP_FRIENDLY_Ketharas|r
    >>Report back Ketharas on Mount Hyjal.
    .turnin 93773 >>Turn in The Pact
    .accept 96930 >>Accept The Capricious Corvid
    .accept 92171 >>Accept Taking to New Heights
    .target Ketharas
step
    .goto Mount Hyjal,48.3,85.7
    >>Talk to |cRXP_FRIENDLY_Curious Crow|r
    >>Return to the Curious Crow.
    .turnin 96930 >>Turn in The Capricious Corvid
    .accept 96931 >>Accept Heading Up the Mountain
    .target Curious Crow
step
    .goto Mount Hyjal,41.3,45.3
    >>Talk to |cRXP_FRIENDLY_Jereman|r
    >>Touch the Crow Effigy on the bridge overlooking the Cradle of Tranquility to call the Wild God, Jereman.
    .turnin 96931 >>Turn in Heading Up the Mountain
    .accept 96939 >>Accept The Balance of Life and Death
    .accept 96964 >>Accept A Clever Creature
    .target Jereman
step
    .goto Mount Hyjal,27.1,50.0
    >>Talk to the Wild God |cRXP_FRIENDLY_Marrosis|r
    .turnin 96939 >>Turn in The Balance of Life and Death
    .accept 92317 >>Accept Stolen Life
    .target Marrosis
step
    .goto Mount Hyjal,24.0,54.8
    >>In the Scourge ruins, kill |cRXP_ENEMY_Forgotten Soldiers|r, |cRXP_ENEMY_Fleshflay Raveners|r or |cRXP_ENEMY_Death Wailers|r until one drops a |cRXP_LOOT_Drop of Stolen Life|r. Keep it for Ketharas.
    .complete 92317,1
    .mob Forgotten Soldier
    .mob Fleshflay Ravener
    .mob Death Wailer
step
    .goto Mount Hyjal,54.3,64.0
    >>At the Shrine of Aviana, talk to |cRXP_FRIENDLY_Skylord Omnuron|r
    .turnin 92171 >>Turn in Taking to New Heights
    .accept 92500 >>Accept A Bit of the Sky
    .target Skylord Omnuron
step
    .goto Mount Hyjal,51.5,58.2
    >>Search the |cRXP_ENEMY_Wormwing|r harpy nests for |cRXP_LOOT_The Jewel of the Horizon|r. Keep it for Ketharas.
    .complete 92500,1
step
    .goto Mount Hyjal,60.0,49.4
    >>Head north to the Wild God |cRXP_FRIENDLY_Renalard|r
    .turnin 96964 >>Turn in A Clever Creature
    .accept 92335 >>Accept Ashes of the Legion Ascent
    .target Renalard
step
    .goto Mount Hyjal,57.2,36.6
    >>Grab a pinch of |cRXP_LOOT_Azgalor's Ashes|r from the ruins of Dae'gun
    .complete 92335,1
step
    .goto Mount Hyjal,73.34,81.88
    >>Go to |cRXP_FRIENDLY_Ketharas|r in his cave in the Tainted Foothills. The Staff of the Mountain only shows up once all three of these are turned in.
    .turnin 92317 >>Turn in Stolen Life
    .turnin 92500 >>Turn in A Bit of the Sky
    .turnin 92335 >>Turn in Ashes of the Legion Ascent
    .accept 90647 >>Accept The Staff of the Mountain
    .target Ketharas
step
    .goto Mount Hyjal,68.85,50.6
    >>Travel up to the Summit of Eternity and talk to |cRXP_FRIENDLY_Tiala Whitemane|r
    >>|cRXP_WARN_Paying Back the Pact and Ve'han's Fall are ELITE quests.|r
    .turnin 90647 >>Turn in The Staff of the Mountain
    .accept 92169 >>Accept Paying Back the Pact
    .target Tiala Whitemane
step
    .goto Mount Hyjal,74.9,34.0
    >>Go north to the Blackthorne Pact. Use the |cRXP_LOOT_Staff of the Mountain|r on 10 Pact members to strip their wards, then kill them.
    .use 267079
    .complete 92169,1
    .mob Blackthorne Cultist
    .mob Blackthorne Adept
step
    .goto Mount Hyjal,68.85,50.6
    >>Return to |cRXP_FRIENDLY_Tiala Whitemane|r
    .turnin 92169 >>Turn in Paying Back the Pact
    .accept 92833 >>Accept Ve'han's Fall
    .target Tiala Whitemane
step
    .goto Mount Hyjal,76.7,33.6
    >>Use the |cRXP_LOOT_Staff of the Mountain|r to strip |cRXP_ENEMY_Ve'han Talongrasp|r of his stolen power, then kill him
    .use 267079
    .complete 92833,1
    .mob Ve'han Talongrasp
step
    .goto Mount Hyjal,76.9,35.4
    >>Bonus (+50 Guardians of Hyjal rep): click the |cRXP_PICK_Bookshelf|r and take Ve'han's Research Notes
    .accept 93521 >>Accept Challenger of the Gods
step
    .goto Mount Hyjal,68.85,50.6
    >>Return to |cRXP_FRIENDLY_Tiala Whitemane|r
    .turnin 92833 >>Turn in Ve'han's Fall
    .turnin 93521 >>Turn in Challenger of the Gods
    .accept 93848 >>Accept Work Well Done
    .target Tiala Whitemane
step
    .goto Mount Hyjal,73.34,81.88
    >>Fly down to the Tainted Foothills and talk to |cRXP_FRIENDLY_Ketharas|r
    >>|cRXP_WARN_Choose one: |r|cff0070dd|Hitem:275736|h[Horn of Ve'han]|h|r|cRXP_WARN_, |r|cff0070dd|Hitem:275737|h[Hermit's Pauldron]|h|r|cRXP_WARN_, |r|cff0070dd|Hitem:275739|h[Wild Wristguards]|h|r|cRXP_WARN_, |r|cff0070dd|Hitem:275740|h[Ring of Nature's Cycles]|h|r|cRXP_WARN_ or |r|cff0070dd|Hitem:275741|h[Ketharas' Linked Belt]|h|r|cRXP_WARN_.|r
    .turnin 93848 >>Turn in Work Well Done
    .target Ketharas
]])

-------------------------------------------------------------------------------
-- Mount Hyjal > 4) The Dying Ancients - Sunderbark Vigil
--    Hyacinth and Fraxinus in the Tainted Foothills.
-------------------------------------------------------------------------------
RXPGuides.RegisterGuide(GROUP, [[
#forever
#version 2
<< Horde
#subgroup Mount Hyjal
#name 4) The Dying Ancients - Sunderbark Vigil
#next 5) Return to Jereman - Jereman's Bauble

step
    .goto Mount Hyjal,54.0,84.4
    >>Talk to |cRXP_FRIENDLY_Hyacinth|r
    >>|cRXP_WARN_Chain reward:|r |cff0070dd|Hitem:276754|h[Sunderbark Vigil]|h|r
    .accept 91754 >>Accept Rub Some Dirt In It
    .accept 91755 >>Accept Leaves to Ligatures
    .target Hyacinth
step
    >>Collect 6 samples of Untainted Soil from around the foothills of Mount Hyjal.
    >>Get |cRXP_LOOT_Untainted Soil|r
    >>|cRXP_WARN_The quest data has no spawn points for this.|r
    .complete 91754,1
step
    >>Collect 12 Verdant Leaves from Tainted Shrubbery in the foothills of Mount Hyjal.
    >>Get |cRXP_LOOT_Verdant Leaves|r from |cRXP_ENEMY_Tainted Shrubbery|r
    >>|cRXP_WARN_The quest data has no spawn points for this.|r
    .complete 91755,1
    .mob Tainted Shrubbery
step
    .goto Mount Hyjal,54.0,84.4
    >>Talk to |cRXP_FRIENDLY_Hyacinth|r
    .turnin 91754 >>Turn in Rub Some Dirt In It
    .turnin 91755 >>Turn in Leaves to Ligatures
    .accept 91770 >>Accept Bark Bite
    .target Hyacinth
step
    .goto Mount Hyjal,53.4,84.3
    >>Apply the poultice to Fraxinus.
    >>|cRXP_FRIENDLY_Fraxinus|r
    .complete 91770,1
step
    .goto Mount Hyjal,53.4,84.3
    >>Talk to |cRXP_FRIENDLY_Fraxinus|r
    .turnin 91770 >>Turn in Bark Bite
    .accept 92959 >>Accept The Dying Ancients
    .target Fraxinus
step
    .goto Mount Hyjal,53.4,84.3
    >>Talk to |cRXP_FRIENDLY_Fraxinus|r
    >>Hunt down and destroy the corrupted ancient Sunderbark, then plant a seed in his remains.
    .turnin 92959 >>Turn in The Dying Ancients
    .target Fraxinus
]])

-------------------------------------------------------------------------------
-- Mount Hyjal > 5) Return to Jereman - Jereman's Bauble
--    Tiala Whitemane (Summit of Eternity) sends you back to Jereman.
-------------------------------------------------------------------------------
RXPGuides.RegisterGuide(GROUP, [[
#forever
#version 2
<< Horde
#subgroup Mount Hyjal
#name 5) Return to Jereman - Jereman's Bauble
#next 6) Bait the Beast - Chimaera Wing Cape

step
    .goto Mount Hyjal,68.8,50.6
    >>Talk to |cRXP_FRIENDLY_Tiala Whitemane|r
    >>|cRXP_WARN_Chain reward:|r |cff0070dd|Hitem:275738|h[Jereman's Bauble]|h|r
    .accept 99670 >>Accept Return to Jereman
    .target Tiala Whitemane
step
    .goto Mount Hyjal,41.3,45.3
    >>Talk to |cRXP_FRIENDLY_Jereman|r
    >>Return to Jereman at the Cradle of Tranquility.
    .turnin 99670 >>Turn in Return to Jereman
    .target Jereman
]])

-------------------------------------------------------------------------------
-- Mount Hyjal > 6) Bait the Beast - Chimaera Wing Cape
--    Kaylaena's parts chain, Twisted Tools and A Thorn in the Paw, then Bait the Beast.
--    QuestieDB says Bait the Beast needs Drum Up Trouble, Twisted Tools and A Thorn in the Paw turned in.
-------------------------------------------------------------------------------
RXPGuides.RegisterGuide(GROUP, [[
#forever
#version 2
<< Horde
#subgroup Mount Hyjal
#name 6) Bait the Beast - Chimaera Wing Cape

step
    .goto Mount Hyjal,60.1,61.2
    >>Talk to |cRXP_FRIENDLY_Kaylaena Springwhisper|r
    >>|cRXP_WARN_Chain reward:|r |cff0070dd|Hitem:275711|h[Chimaera Wing Cape]|h|r
    .accept 92008 >>Accept Premiere Parts
    .target Kaylaena Springwhisper
step
    .goto Winterspring,61.3,36.9
    >>Talk to |cRXP_FRIENDLY_Nami|r in Everlook
    >>Retrieve Kaylaena Springbolt's parts order from Nami in Everlook.
    .turnin 92008 >>Turn in Premiere Parts
    .accept 92009 >>Accept Crate Expectations
    .target Nami
step
    .goto Mount Hyjal,60.4,62.2
    >>Gently transport the crate of parts and baubles to Kaylaena Springwhisper in Mount Hyjal.
    .complete 92009,1
step
    .goto Mount Hyjal,60.1,61.2
    >>Talk to |cRXP_FRIENDLY_Kaylaena Springwhisper|r
    .turnin 92009 >>Turn in Crate Expectations
    .target Kaylaena Springwhisper
step
    .goto Mount Hyjal,68.85,50.6
    >>Talk to |cRXP_FRIENDLY_Tiala Whitemane|r at the Summit of Eternity.
    .accept 93407 >>Accept A Thorn in the Paw
    .target Tiala Whitemane
step
    .goto Mount Hyjal,71.0,43.5
    >>Collect |cRXP_LOOT_Thorn Seeds|r in the forests around the summit.
    >>|cRXP_WARN_The quest data has no spawn points for the seeds; the woods north of the summit camp are where the old route picks them up.|r
    .complete 93407,1
step
    .goto Mount Hyjal,68.85,50.6
    >>Talk to |cRXP_FRIENDLY_Tiala Whitemane|r
    .turnin 93407 >>Turn in A Thorn in the Paw
    .target Tiala Whitemane
step
    .goto Mount Hyjal,60.1,61.2
    >>Talk to |cRXP_FRIENDLY_Kaylaena Springwhisper|r at her workshop.
    .accept 92011 >>Accept Rubble Rummage
    .target Kaylaena Springwhisper
step
    .goto Mount Hyjal,60.1,61.2
    >>Scavenge the remains of the Horde base for 5 |cRXP_LOOT_Frayed Wire|r, 5 |cRXP_LOOT_Warped Metal Scrap|r and 5 |cRXP_LOOT_Calcified Excrement|r
    >>|cRXP_WARN_The quest data has no spawn points for these piles.|r
    .complete 92011,1
    .complete 92011,2
    .complete 92011,3
step
    .goto Mount Hyjal,60.1,61.2
    >>Return to |cRXP_FRIENDLY_Kaylaena Springwhisper|r
    .turnin 92011 >>Turn in Rubble Rummage
    .accept 92328 >>Accept Siegecraft
    .target Kaylaena Springwhisper
step
    .goto Mount Hyjal,60.1,61.2
    >>Turn the two gears and connect the two battery terminals on both sides of |cRXP_PICK_Kaylaena's Glaive Thrower|r
    .complete 92328,1
    .complete 92328,2
    .complete 92328,3
    .complete 92328,4
step
    .goto Mount Hyjal,60.1,61.2
    >>Return to |cRXP_FRIENDLY_Kaylaena Springwhisper|r
    .turnin 92328 >>Turn in Siegecraft
    .accept 92329 >>Accept Drum Up Trouble
    .target Kaylaena Springwhisper
step
    .goto Mount Hyjal,61.0,62.7
    >>Walk to the ridge south of the workshop and make a loud commotion to draw the chimaera |cRXP_ENEMY_Ghansurok|r into range of the glaive thrower
    >>|cRXP_WARN_Ghansurok is a level 61 ELITE.|r
    .complete 92329,1
    .complete 92329,2
    .mob Ghansurok
step
    .goto Mount Hyjal,60.1,61.2
    >>Return to |cRXP_FRIENDLY_Kaylaena Springwhisper|r. Rewards: |cff1eff00|Hitem:275701|h[Copper Plated Pipe]|h|r, |cff1eff00|Hitem:275700|h[Glaive Thrower Muffler]|h|r or |cff1eff00|Hitem:275698|h[Yaely's Mending Tool]|h|r.
    .turnin 92329 >>Turn in Drum Up Trouble
    .target Kaylaena Springwhisper
step
    .goto Mount Hyjal,68.9,48.4
    >>Travel up to the Summit of Eternity and talk to |cRXP_FRIENDLY_Toron Rockhoof|r
    .accept 92533 >>Accept Twisted Tools
    .target Toron Rockhoof
step
    .goto Mount Hyjal,74.9,34.0
    >>At the Blackthorne Pact, kill |cRXP_ENEMY_Blackthorne Cultists|r for a |cRXP_LOOT_Wicked Ritualist's Kris|r and |cRXP_ENEMY_Blackthorne Adepts|r for a |cRXP_LOOT_Recoiling Gnarlybark Staff|r
    .complete 92533,1
    .complete 92533,2
    .mob Blackthorne Cultist
    .mob Blackthorne Adept
step
    .goto Mount Hyjal,68.9,48.4
    >>Return to |cRXP_FRIENDLY_Toron Rockhoof|r. Rewards: |cff1eff00|Hitem:275645|h[Reforged Spear]|h|r, |cff1eff00|Hitem:275647|h[Cleansed Ritual Kris]|h|r or |cff1eff00|Hitem:275648|h[Purified Gnarlybark Staff]|h|r.
    .turnin 92533 >>Turn in Twisted Tools
    .target Toron Rockhoof
step
    .goto Mount Hyjal,68.7,46.8
    >>Talk to |cRXP_FRIENDLY_Fayran Elthas|r
    .accept 93444 >>Accept Bait the Beast
    .target Fayran Elthas
step
    .goto Mount Hyjal,69.3,23.8
    >>Kill a |cRXP_ENEMY_Nightsaber Guardian|r for its haunch (no spawn points in the data), then use the haunch on the northern ridge of the summit to bait out |cRXP_ENEMY_Ghansurok|r. Kill him and take his heart.
    >>|cRXP_WARN_Ghansurok is a level 61 ELITE.|r
    .complete 93444,1
    .mob Nightsaber Guardian
    .mob Ghansurok
step
    .goto Mount Hyjal,68.7,46.8
    >>Return to |cRXP_FRIENDLY_Fayran Elthas|r and pick |cff0070dd|Hitem:275711|h[Chimaera Wing Cape]|h|r. The other choice is |cff0070dd|Hitem:275708|h[Ghansurok Hide Tunic]|h|r.
    .turnin 93444 >>Turn in Bait the Beast
    .target Fayran Elthas
]])
