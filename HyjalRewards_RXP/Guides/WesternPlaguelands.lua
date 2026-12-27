-- Quests > Western Plaguelands  (local build, test version, 0.7.0)
-- Quest IDs, NPCs and coordinates come from QuestieDB Forever, rewards from Wowhead Forever
-- and outof.games. Not played in game yet. Spots the data doesn't have are marked in the step text.
--
--   In Dreams - Mark of Fordring / Ornate Adamantium Breastplate
local _, ns = ...
if not ns.enabled then return end
local GROUP = ns.GROUP

-------------------------------------------------------------------------------
-- Western Plaguelands > In Dreams - Mark of Fordring / Ornate Adamantium Breastplate
-------------------------------------------------------------------------------
RXPGuides.RegisterGuide(GROUP, [[
#forever
#version 2
<< Horde
#subgroup Western Plaguelands
#name In Dreams - Mark of Fordring / Ornate Adamantium Breastplate

step
    .goto Eastern Plaguelands,5.2,35.6
    >>Talk to |cRXP_FRIENDLY_Tirion Fordring|r
    >>|cRXP_WARN_Chain reward:|r |cff0070dd|Hitem:15411|h[Mark of Fordring]|h|r / |cff0070dd|Hitem:15413|h[Ornate Adamantium Breastplate]|h|r
    .accept 5542 >>Accept Demon Dogs
    .target Tirion Fordring
step
    >>Slay 20 Plaguehound Runts, 5 Plaguehounds and 5 Frenzied Plaguehounds. Return to Tirion Fordring when the task is complete.
    >>Kill |cRXP_ENEMY_Plaguehound Runt|r
    >>|cRXP_WARN_The quest data has no spawn points for this.|r
    .complete 5542,1
    .mob Plaguehound Runt
step
    .goto Eastern Plaguelands,56.3,51.0
    >>Kill |cRXP_ENEMY_Plaguehound|r
    >>|cRXP_WARN_Spawns spread between roughly 40,44 and 70,61.|r
    .complete 5542,2
    .mob Plaguehound
step
    >>Kill |cRXP_ENEMY_Frenzied Plaguehound|r
    >>|cRXP_WARN_The quest data has no spawn points for this.|r
    .complete 5542,3
    .mob Frenzied Plaguehound
step
    .goto Eastern Plaguelands,5.2,35.6
    >>Talk to |cRXP_FRIENDLY_Tirion Fordring|r
    .turnin 5542 >>Turn in Demon Dogs
    .accept 5543 >>Accept Blood Tinged Skies
    .target Tirion Fordring
step
    >>Slay 30 Plaguebats and return to Tirion Fordring.
    >>Kill |cRXP_ENEMY_Plaguebat|r
    >>|cRXP_WARN_The quest data has no spawn points for this.|r
    .complete 5543,1
    .mob Plaguebat
step
    .goto Eastern Plaguelands,5.2,35.6
    >>Talk to |cRXP_FRIENDLY_Tirion Fordring|r
    .turnin 5543 >>Turn in Blood Tinged Skies
    .accept 5544 >>Accept Carrion Grubbage
    .target Tirion Fordring
step
    >>Seek out the Carrion Grubs and Devourers of the region. Slay them and harvest their meat. Return to Tirion Fordring when you have gathered 15 Slabs of Carrion Worm Meat.
    >>Get |cRXP_LOOT_Slab of Carrion Worm Meat|r from |cRXP_ENEMY_Carrion Grub|r, |cRXP_ENEMY_Carrion Devourer|r, |cRXP_ENEMY_Random Worm|r
    >>|cRXP_WARN_The quest data has no spawn points for this.|r
    .complete 5544,1
    .mob Carrion Grub
    .mob Carrion Devourer
    .mob Random Worm
step
    .goto Eastern Plaguelands,5.2,35.6
    >>Talk to |cRXP_FRIENDLY_Tirion Fordring|r
    .turnin 5544 >>Turn in Carrion Grubbage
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
    .goto Eastern Plaguelands,5.2,35.6
    >>Talk to |cRXP_FRIENDLY_Tirion Fordring|r
    .turnin 5781 >>Turn in Of Forgotten Memories
    .accept 5845 >>Accept Of Lost Honor
    .target Tirion Fordring
step
    .goto Eastern Plaguelands,62.5,26.8
    >>Travel to Northdale, in the northeastern region of the Eastern Plaguelands, and recover the Symbol of Lost Honor. Return to Tirion Fordring upon completion of your objective.
    >>Get |cRXP_LOOT_Symbol of Lost Honor|r from |cRXP_PICK_Symbol of Lost Honor|r
    .complete 5845,1
step
    .goto Eastern Plaguelands,5.2,35.6
    >>Talk to |cRXP_FRIENDLY_Tirion Fordring|r
    .turnin 5845 >>Turn in Of Lost Honor
    .accept 5846 >>Accept Of Love and Family
    .target Tirion Fordring
step
    .goto Western Plaguelands,65.8,75.4
    >>Talk to |cRXP_FRIENDLY_Artist Renfray|r
    >>Travel to island of Caer Darrow, in the south-central region of the Plaguelands, and look for any clues as to the whereabouts of the painting.
    .turnin 5846 >>Turn in Of Love and Family
    .accept 5848 >>Accept Of Love and Family
    .target Artist Renfray
step
    .goto Eastern Plaguelands,26.5,10.4
    >>Enter Stratholme by the main gate (the Scarlet side). In the Scarlet Bastion, the painting |cRXP_LOOT_Of Love and Family|r hangs hidden behind a painting of the twin moons.
    >>|cRXP_WARN_This is a dungeon: go with a group.|r
    .complete 5848,1
step
    .goto Eastern Plaguelands,5.2,35.6
    >>Bring the painting to |cRXP_FRIENDLY_Tirion Fordring|r at his hut on the western edge of the Eastern Plaguelands
    >>|cRXP_WARN_Chain reward: |r|cff0070dd|Hitem:15411|h[Mark of Fordring]|h|r|cRXP_WARN_ (neck, +26 AP, +1% crit) or |r|cff0070dd|Hitem:15418|h[Shimmering Platinum Warhammer]|h|r|cRXP_WARN_ (2H, 53.9 DPS + Nature proc)|r
    .turnin 5848 >>Turn in Of Love and Family
    .accept 5861 >>Accept Find Myranda
    .target Tirion Fordring
step
    .goto Western Plaguelands,50.8,77.8
    >>Ride to Uther's Tomb in the south of the Western Plaguelands and show |cRXP_FRIENDLY_Myranda the Hag|r Tirion's Gift
    >>Then talk to her again and ask for the |cRXP_FRIENDLY_Scarlet Illusion|r
    .turnin 5861 >>Turn in Find Myranda
    .accept 5862 >>Accept Scarlet Subterfuge
    .target Myranda the Hag
step
    .goto Western Plaguelands,42.0,14.8
    >>With the illusion active, ride north into Hearthglen. |cRXP_FRIENDLY_Highlord Taelan Fordring|r is inside Mardenholde Keep.
    >>|cRXP_WARN_Don't let the illusion drop: without it the Scarlets in Hearthglen attack you.|r
    .turnin 5862 >>Turn in Scarlet Subterfuge
    .accept 5944 >>Accept In Dreams
    .target Highlord Taelan Fordring
step
    .goto Western Plaguelands,53.9,24.3
    >>Escort |cRXP_FRIENDLY_Taelan|r out of Hearthglen. East of the town |cRXP_ENEMY_Grand Inquisitor Isillien|r and his |cRXP_ENEMY_Crimson Elites|r ambush you; Tirion rides in to help.
    >>|cRXP_WARN_Hard escort (elites): a group is strongly recommended.|r
    .complete 5944,1
step
    .goto Western Plaguelands,54.0,24.4
    >>Talk to |cRXP_FRIENDLY_Lord Tirion Fordring|r right where the fight ended and pick |cff0070dd|Hitem:15411|h[Mark of Fordring]|h|r
    >>|cRXP_WARN_If he's gone, turn the quest in at his hut in the Eastern Plaguelands (5.2,35.6) instead.|r
    .turnin 5944 >>Turn in In Dreams
    .target Lord Tirion Fordring
]])
