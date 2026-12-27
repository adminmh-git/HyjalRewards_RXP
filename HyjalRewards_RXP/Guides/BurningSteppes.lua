-- Quests > Burning Steppes  (local build, test version, 0.7.0)
-- Quest IDs, NPCs and coordinates come from QuestieDB Forever, rewards from Wowhead Forever
-- and outof.games. Not played in game yet. Spots the data doesn't have are marked in the step text.
--
--   Red Bag Blues - Red Bag
local _, ns = ...
if not ns.enabled then return end
local GROUP = ns.GROUP

-------------------------------------------------------------------------------
-- Burning Steppes > Red Bag Blues - Red Bag
--    Nami in Everlook lost her bag over the Burning Steppes. The bag sits at 53.0,24.2 there
--    (QuestieDB object "Red Bag"). My data has no slot count for the Red Bag.
-------------------------------------------------------------------------------
RXPGuides.RegisterGuide(GROUP, [[
#forever
#version 2
<< Horde
#subgroup Burning Steppes
#name Red Bag Blues - Red Bag

step
    .goto Winterspring,61.3,36.9
    >>Talk to |cRXP_FRIENDLY_Nami|r in Everlook
    >>|cRXP_WARN_Chain reward:|r |cRXP_LOOT_|Hitem:226697|h[Red Bag]|h|r
    >>|cRXP_WARN_If she doesn't offer Red Bag Blues, it may need an earlier quest of hers; my quest data lists none.|r
    .accept 84146 >>Accept Red Bag Blues
    .target Nami
step
    .goto Burning Steppes,53.0,24.2
    >>Find the |cRXP_PICK_Red Bag|r lying on a table in the Burning Steppes and turn the quest in there
    .turnin 84146 >>Turn in Red Bag Blues
]])
