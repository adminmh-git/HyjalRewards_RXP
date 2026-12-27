-- Quest reward guides for RestedXP (local build, test version, 0.8.0).
-- RestedXP menu: Quests > <zone or dungeon> > <quest chain - reward>.
--                Gold 60 > <zone> > <zone> - route (~Ng): paying quests of a zone in walking order.
-- Shared setup for every guide file: group names, faction check, Mount Hyjal map id.
local _, ns = ...

ns.GROUP = "Quests"
ns.GOLD = "Gold 60"
ns.enabled = UnitFactionGroup("player") == "Horde"
    and type(RXPGuides) == "table" and type(RXPGuides.RegisterGuide) == "function"

-- RXP's Forever map table has no entry for Mount Hyjal yet (same fix as HyjalHorde_RXP).
if ns.enabled and RXP and RXP.mapId and not RXP.mapId["Mount Hyjal"] then
    RXP.mapId["Mount Hyjal"] = 2482
end

-- Item links in the guide text use the item quality colours (grey, white, green, blue, purple, orange).
-- RXP swaps every |c<hex> colour it doesn't know for its error colour, so register these as known colours.
local colours = ns.enabled and RXP and RXP.guideTextColors
if type(colours) == "table" then
    for _, hex in ipairs({ "ff9d9d9d", "ffffffff", "ff1eff00", "ff0070dd", "ffa335ee", "ffff8000" }) do
        colours[hex] = colours[hex] or hex
    end
end
