-- Vanaguide :: guides/bastok_mission_2_2.lua
-- Source-derived from the local LandSandBoat mission script
-- (scripts/missions/bastok/2_2_Wading_Beasts.lua) and data/missions.lua.
--
-- Copyright (c) 2026 Bates LLC. All rights reserved.

local G = require('core.guide')

G.register({
    name = "Bastok - Wading Beasts",
    author = 'Vanaguide',
    levels = '1+',
    desc = "Trade a lizard egg to Alois for 250 rank points. Repeatable.",
    steps = [[
A Accept Wading Beasts from a Bastok gate guard.|MA|bastok,4|Z|235|POS|-361.9,-169.13|NPC|Cleades|N|Mission 4 is offered by Cleades in Bastok Markets, Rashid in Bastok Mines, Malduc in Metalworks, or Argus in Port Bastok. This guide routes to Cleades as the default.|
F Travel to the Metalworks.|Z|237|
T Trade one Lizard Egg to Alois to complete the mission.|M|bastok,4|Z|237|POS|96,14|NPC|Alois|N|Ash Lizards in Ifrit's Cauldron drop Lizard Eggs. The trade completes the mission for 250 rank points and the mission can be repeated for more points.|
]],
})
