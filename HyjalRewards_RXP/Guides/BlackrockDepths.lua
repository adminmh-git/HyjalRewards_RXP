-- Quests > Blackrock Depths  (local build, test version, 0.7.0)
-- Quest IDs, NPCs and coordinates come from QuestieDB Forever, rewards from Wowhead Forever
-- and outof.games. Not played in game yet. Spots the data doesn't have are marked in the step text.
--
--   The Love Potion - Private Rocknot's Spare Bracers
--   The Princess Saved? - Thrall's Resolve / Eye of Orgrimmar
local _, ns = ...
if not ns.enabled then return end
local GROUP = ns.GROUP

-------------------------------------------------------------------------------
-- Blackrock Depths > The Love Potion - Private Rocknot's Spare Bracers
--    Mistress Nagmara stands in the Grim Guzzler. The errands are outside: Gromsblood (herb,
--    Felwood, or the Auction House), Giant Silver Veins (Azshara giants), and Un'Goro water.
-------------------------------------------------------------------------------
RXPGuides.RegisterGuide(GROUP, [[
#forever
#version 2
<< Horde
#subgroup Blackrock Depths
#name The Love Potion - Private Rocknot's Spare Bracers

step
    .goto Searing Gorge,34.8,85.3
    >>Enter Blackrock Depths and talk to |cRXP_FRIENDLY_Mistress Nagmara|r in the Grim Guzzler
    >>|cRXP_WARN_Chain reward:|r |cff0070dd|Hitem:270121|h[Private Rocknot's Spare Bracers]|h|r
    >>|cRXP_WARN_This is a dungeon: go with a group.|r
    .accept 4201 >>Accept The Love Potion
    .target Mistress Nagmara
step
    .goto Azshara,60.1,52.8
    >>Kill |cRXP_ENEMY_Cliff Giants|r (Breakers, Thunderers, Walkers) in Azshara for 10 |cRXP_LOOT_Giant Silver Veins|r
    .complete 4201,2
    .mob Cliff Breaker
    .mob Cliff Thunderer
    .mob Cliff Walker
step
    .goto Un'Goro Crater,32.0,49.6
    >>Fill |cRXP_LOOT_Nagmara's Vial|r at Golakka Crater in Un'Goro Crater
    .use 11412
    .complete 4201,3
step
    .goto Felwood,48.1,46.6
    >>Gather 4 |cRXP_LOOT_Gromsblood|r. It grows across Felwood (needs Herbalism); otherwise buy it at the Auction House.
    .complete 4201,1
step
    .goto Searing Gorge,34.8,85.3
    >>Return to |cRXP_FRIENDLY_Mistress Nagmara|r in Blackrock Depths and pick |cff0070dd|Hitem:270121|h[Private Rocknot's Spare Bracers]|h|r (plate). The other choices are |cff0070dd|Hitem:11962|h[Manacle Cuffs]|h|r, |cff0070dd|Hitem:11866|h[Nagmara's Whipping Belt]|h|r and |cff0070dd|Hitem:270120|h[Boots of Requite]|h|r.
    .turnin 4201 >>Turn in The Love Potion
    .target Mistress Nagmara
]])

-------------------------------------------------------------------------------
-- Blackrock Depths > The Princess Saved? - Thrall's Resolve / Eye of Orgrimmar
--    Thunderheart (Kargath) -> Commander Gor'shak inside Blackrock Depths -> Thrall. Do not let Moira die.
-------------------------------------------------------------------------------
RXPGuides.RegisterGuide(GROUP, [[
#forever
#version 2
<< Horde
#subgroup Blackrock Depths
#name The Princess Saved? - Thrall's Resolve / Eye of Orgrimmar

step
    .goto Badlands,3.3,48.3
    >>Talk to |cRXP_FRIENDLY_Thunderheart|r
    >>|cRXP_WARN_Chain reward:|r |cff0070dd|Hitem:12544|h[Thrall's Resolve]|h|r / |cff0070dd|Hitem:12545|h[Eye of Orgrimmar]|h|r
    .accept 3906 >>Accept Disharmony of Flame
    .target Thunderheart
step
    .goto Searing Gorge,34.8,85.3
    >>Travel to the quarry in Blackrock Mountain and slay Overmaster Pyron. Return to Thunderheart when you have completed this assignment.
    >>Kill |cRXP_ENEMY_Overmaster Pyron|r inside Blackrock Mountain
    >>|cRXP_WARN_Overmaster Pyron is a level 52 ELITE. This is a dungeon: go with a group.|r
    .complete 3906,1
    .mob Overmaster Pyron
step
    .goto Badlands,3.3,48.3
    >>Talk to |cRXP_FRIENDLY_Thunderheart|r
    .turnin 3906 >>Turn in Disharmony of Flame
    .target Thunderheart
step
    .goto Badlands,6.0,47.7
    >>Talk to |cRXP_FRIENDLY_Galamav the Marksman|r
    .accept 3981 >>Accept Commander Gor'shak
    .target Galamav the Marksman
step
    .goto Searing Gorge,34.8,85.3
    >>Talk to |cRXP_FRIENDLY_Commander Gor'shak|r inside Blackrock Depths
    >>Find Commander Gor'shak in Blackrock Depths. You recall that the crudely drawn picture of the orc included bars drawn over the portrait. Perhaps you should search for a prison of some sort.
    .turnin 3981 >>Turn in Commander Gor'shak
    .accept 4001 >>Accept What Is Going On?
    .target Commander Gor'shak
step
    .goto Searing Gorge,34.8,85.3
    >>Speak with Kharan Mighthammer and gather information about Princess Moira Bronzebeard's kidnapping. Take that information to Thrall in Orgrimmar. You recall Gor'shak mentioning that Kharan is being held in a cell nearby.
    >>|cRXP_FRIENDLY_Kharan Mighthammer|r inside Blackrock Depths
    >>|cRXP_WARN_This is a dungeon: go with a group.|r
    .complete 4001,1
step
    .goto Orgrimmar,31.7,37.8
    >>Talk to |cRXP_FRIENDLY_Thrall|r
    .turnin 4001 >>Turn in What Is Going On?
    .accept 4002 >>Accept The Eastern Kingdom
    .target Thrall
step
    .goto Orgrimmar,31.7,37.8
    >>Talk to |cRXP_FRIENDLY_Thrall|r
    >>Speak with Thrall if you are prepared to take on the mission he has planned.
    .turnin 4002 >>Turn in The Eastern Kingdom
    .accept 4003 >>Accept The Royal Rescue
    .target Thrall
step
    .goto Searing Gorge,34.8,85.3
    >>Slay Emperor Dagran Thaurissan and free Princess Moira Bronzebeard from his evil spell.
    >>Kill |cRXP_ENEMY_Emperor Dagran Thaurissan|r inside Blackrock Depths
    >>|cRXP_WARN_Emperor Dagran Thaurissan is a level 59 ELITE. This is a dungeon: go with a group.|r
    .complete 4003,1
    .mob Emperor Dagran Thaurissan
step
    .goto Searing Gorge,34.8,85.3
    >>Talk to |cRXP_FRIENDLY_Princess Moira Bronzebeard|r inside Blackrock Depths
    .turnin 4003 >>Turn in The Royal Rescue
    .accept 4004 >>Accept The Princess Saved?
    .target Princess Moira Bronzebeard
step
    .goto Orgrimmar,31.7,37.8
    >>Talk to |cRXP_FRIENDLY_Thrall|r
    >>Return to Thrall!
    .turnin 4004 >>Turn in The Princess Saved?
    .target Thrall
]])
