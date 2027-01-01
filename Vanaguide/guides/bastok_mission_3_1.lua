-- Vanaguide :: guides/bastok_mission_3_1.lua
-- Source-derived from the local LandSandBoat mission script
-- (scripts/missions/bastok/3_1_The_Four_Musketeers.lua) and data/missions.lua.
--
-- Copyright (c) 2026 Bates LLC. All rights reserved.

local G = require('core.guide')

G.register({
    name = "Bastok - The Four Musketeers",
    author = 'Vanaguide',
    levels = '1+',
    desc = "Thin the Quadav ranks in Beadeaux: 20 kills for 350 rank points.",
    steps = [[
A Accept The Four Musketeers from a Bastok gate guard.|MA|bastok,10|Z|235|POS|-361.9,-169.13|NPC|Cleades|N|Mission 10 is offered by Cleades in Bastok Markets, Rashid in Bastok Mines, Malduc in Metalworks, or Argus in Port Bastok. This guide routes to Cleades as the default.|
F Travel to the Metalworks.|Z|237|
t Talk to Iron Eater and take the first option.|Z|237|POS|92.9,1.8|NPC|Iron Eater|N|Iron Eater sends you into Beadeaux to cut the Quadav force down to size. Ayame and Naji have extra scenes but change nothing.|
F Travel to Beadeaux.|Z|147|N|The zone-in scene drops you inside; the count starts on your first Copper Quadav kill.|
K Defeat 20 Copper Quadavs in Beadeaux.|Z|147|N|Any Copper Quadav in the zone counts and the mission tracks all twenty on its own. Do not leave for Pashhow Marshlands first: the exit scene only completes the mission once all twenty are dead.|
F Zone to Pashhow Marshlands to complete the mission.|M|bastok,10|Z|109|N|Stepping into the Marshlands with twenty kills plays the closing scene for 350 rank points.|
]],
})
