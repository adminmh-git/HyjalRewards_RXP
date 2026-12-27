-- Quests > Dire Maul  (local build, test version, 0.7.0)
-- Quest IDs, NPCs and coordinates come from QuestieDB Forever, rewards from Wowhead Forever
-- and outof.games. Not played in game yet. Spots the data doesn't have are marked in the step text.
--
--   In Demand (weekly) - Undermine Satchel
--   Lethtendris's Web - Lorespinner
--   Shards of the Felvine - Milli's Shield
--   The Treasure of the Shen'dralar - Bonecrusher / Backwood Helm
--   Unfinished Gordok Business - Gordok's Handguards
local _, ns = ...
if not ns.enabled then return end
local GROUP = ns.GROUP

-------------------------------------------------------------------------------
-- Dire Maul > In Demand (weekly) - Undermine Satchel
-------------------------------------------------------------------------------
RXPGuides.RegisterGuide(GROUP, [[
#forever
#version 2
<< Horde
#subgroup Dire Maul
#name In Demand (weekly) - Undermine Satchel

step
    .goto Stranglethorn Vale,28.5,75.9
    >>In Booty Bay, talk to |cRXP_FRIENDLY_Pix Xizzix|r
    >>|cRXP_WARN_Chain reward:|r |cRXP_LOOT_|Hitem:271994|h[Undermine Satchel]|h|r
    >>|cRXP_WARN_Weekly quest, reward |r|cRXP_LOOT_|Hitem:271994|h[Undermine Satchel]|h|r|cRXP_WARN_ (10-100 gold). If Pix offers a different In Demand quest this week, take that one instead: this guide only knows the Dire Maul version.|r
    .accept 96076 >>Accept In Demand - Ancient Elven Curiosities
    .target Pix Xizzix
step
    .goto Feralas,59.2,45.1
    >>Dire Maul: |cRXP_ENEMY_Alzzin the Wildshaper|r (East) drops the |cRXP_LOOT_Felvine Seed|r, |cRXP_ENEMY_King Gordok|r (North) the |cRXP_LOOT_Earthstone Diamond Pinky Ring|r, |cRXP_ENEMY_Prince Tortheldrin|r (West) the |cRXP_LOOT_Ancient Memento|r
    .complete 96076,1
    .complete 96076,2
    .complete 96076,3
step
    .goto Stranglethorn Vale,28.5,75.9
    >>Back to |cRXP_FRIENDLY_Pix Xizzix|r in Booty Bay
    .turnin 96076 >>Turn in In Demand - Ancient Elven Curiosities
    .target Pix Xizzix
]])

-------------------------------------------------------------------------------
-- Dire Maul > Lethtendris's Web - Lorespinner
--    Talo Thornhoof at Camp Mojache; Lethtendris is in Dire Maul East.
-------------------------------------------------------------------------------
RXPGuides.RegisterGuide(GROUP, [[
#forever
#version 2
<< Horde
#subgroup Dire Maul
#name Lethtendris's Web - Lorespinner

step
    .goto Feralas,76.2,43.8
    >>Talk to |cRXP_FRIENDLY_Talo Thornhoof|r
    >>|cRXP_WARN_Chain reward:|r |cff0070dd|Hitem:18491|h[Lorespinner]|h|r
    .accept 7489 >>Accept Lethtendris's Web
    .target Talo Thornhoof
step
    .goto Feralas,64.8,30.2
    >>Bring Lethtendris's Web to Talo Thornhoof at Camp Mojache in Feralas.
    >>Get |cRXP_LOOT_Lethtendris's Web|r from |cRXP_ENEMY_Lethtendris|r inside Dire Maul East
    >>|cRXP_WARN_Lethtendris is a level 57 ELITE. This is a dungeon: go with a group.|r
    .complete 7489,1
    .mob Lethtendris
step
    .goto Feralas,76.2,43.8
    >>Talk to |cRXP_FRIENDLY_Talo Thornhoof|r
    .turnin 7489 >>Turn in Lethtendris's Web
    .target Talo Thornhoof
]])

-------------------------------------------------------------------------------
-- Dire Maul > Shards of the Felvine - Milli's Shield
--    Rabine Saturna in Moonglade; the reliquary is in Silithus, the Felvine in Dire Maul East.
-------------------------------------------------------------------------------
RXPGuides.RegisterGuide(GROUP, [[
#forever
#version 2
<< Horde
#subgroup Dire Maul
#name Shards of the Felvine - Milli's Shield

step
    .goto Moonglade,51.7,45.1
    >>Talk to |cRXP_FRIENDLY_Rabine Saturna|r in Nighthaven
    >>|cRXP_WARN_Chain reward:|r |cff0070dd|Hitem:18535|h[Milli's Shield]|h|r
    .accept 5527 >>Accept A Reliquary of Purity
    .target Rabine Saturna
step
    .goto Silithus,63.2,55.4
    >>Search the ruins of Southwind Village for the |cRXP_PICK_Dusty Reliquary|r and take the |cRXP_LOOT_Reliquary of Purity|r
    .complete 5527,1
step
    .goto Moonglade,51.7,45.1
    >>Return to |cRXP_FRIENDLY_Rabine Saturna|r
    .turnin 5527 >>Turn in A Reliquary of Purity
    .accept 5526 >>Accept Shards of the Felvine
    .target Rabine Saturna
step
    .goto Feralas,64.8,30.2
    >>Enter Dire Maul East and kill |cRXP_ENEMY_Alzzin the Wildshaper|r. Take a shard from the Felvine and seal it in the |cRXP_LOOT_Reliquary of Purity|r.
    >>|cRXP_WARN_This is a dungeon: go with a group.|r
    .use 18539
    .complete 5526,1
    .mob Alzzin the Wildshaper
step
    .goto Moonglade,51.7,45.1
    >>Return to |cRXP_FRIENDLY_Rabine Saturna|r and pick |cff0070dd|Hitem:18535|h[Milli's Shield]|h|r. The other choice is |cff0070dd|Hitem:18536|h[Milli's Lexicon]|h|r.
    .turnin 5526 >>Turn in Shards of the Felvine
    .target Rabine Saturna
]])

-------------------------------------------------------------------------------
-- Dire Maul > The Treasure of the Shen'dralar - Bonecrusher / Backwood Helm
--    Dire Maul West. Bonecrusher: two-hand mace, 53.8 DPS, +26 Str, +1% crit.
-------------------------------------------------------------------------------
RXPGuides.RegisterGuide(GROUP, [[
#forever
#version 2
<< Horde
#subgroup Dire Maul
#name The Treasure of the Shen'dralar - Bonecrusher / Backwood Helm

step
    .goto Feralas,60.3,30.2
    >>Enter Dire Maul West. Talk to the |cRXP_FRIENDLY_Shen'dralar Ancient|r in the courtyard.
    >>|cRXP_WARN_Chain reward:|r |cff0070dd|Hitem:18420|h[Bonecrusher]|h|r / |cff0070dd|Hitem:18421|h[Backwood Helm]|h|r
    >>|cRXP_WARN_This is a dungeon: go with a group.|r
    .accept 7461 >>Accept The Madness Within
    .target Shen'dralar Ancient
step
    >>Kill the guardians at the 5 pylons, then |cRXP_ENEMY_Immol'thar|r inside his prison, then |cRXP_ENEMY_Prince Tortheldrin|r in the Athenaeum
    .complete 7461,1
    .complete 7461,2
    .mob Immol'thar
    .mob Prince Tortheldrin
step
    >>Return to the |cRXP_FRIENDLY_Shen'dralar Ancient|r in the courtyard
    .turnin 7461 >>Turn in The Madness Within
    .accept 7877 >>Accept The Treasure of the Shen'dralar
    .target Shen'dralar Ancient
step
    >>Go back to the Athenaeum and open the |cRXP_PICK_Treasure of the Shen'dralar|r. Pick |cff0070dd|Hitem:18420|h[Bonecrusher]|h|r (two-hand mace) or |cff0070dd|Hitem:18421|h[Backwood Helm]|h|r. The third choice is |cff0070dd|Hitem:18424|h[Sedge Boots]|h|r.
    .turnin 7877 >>Turn in The Treasure of the Shen'dralar
]])

-------------------------------------------------------------------------------
-- Dire Maul > Unfinished Gordok Business - Gordok's Handguards
--    Captain Kromcrush only offers this after a tribute run ("Now you da king"). The Gauntlet
--    of Gordok Might comes from The Prince's Chest in Dire Maul West, behind Prince Tortheldrin.
-------------------------------------------------------------------------------
RXPGuides.RegisterGuide(GROUP, [[
#forever
#version 2
<< Horde
#subgroup Dire Maul
#name Unfinished Gordok Business - Gordok's Handguards

step
    .goto Feralas,62.5,24.9
    >>Enter Dire Maul North and do a tribute run: kill |cRXP_ENEMY_King Gordok|r without killing Guard Mol'dar, Stomper Kreeg, Guard Fengus, Guard Slip'kik or Captain Kromcrush. Then talk to |cRXP_FRIENDLY_Captain Kromcrush|r.
    >>|cRXP_WARN_Chain reward:|r |cff0070dd|Hitem:18366|h[Gordok's Handguards]|h|r
    >>|cRXP_WARN_This is a dungeon: go with a group.|r
    .accept 7703 >>Accept Unfinished Gordok Business
    .target Captain Kromcrush
step
    .goto Feralas,60.3,30.2
    >>In Dire Maul West, kill |cRXP_ENEMY_Prince Tortheldrin|r in the Athenaeum and take the |cRXP_LOOT_Gauntlet of Gordok Might|r from |cRXP_PICK_The Prince's Chest|r
    .complete 7703,1
    .mob Prince Tortheldrin
step
    .goto Feralas,62.5,24.9
    >>Bring the gauntlet to |cRXP_FRIENDLY_Captain Kromcrush|r (again after a tribute run) and pick |cff0070dd|Hitem:18366|h[Gordok's Handguards]|h|r (plate). The others are |cff0070dd|Hitem:18367|h[Gordok's Gauntlets]|h|r, Gloves and Handwraps.
    .turnin 7703 >>Turn in Unfinished Gordok Business
    .target Captain Kromcrush
]])
