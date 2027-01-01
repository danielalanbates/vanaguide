-- Vanaguide :: guides/windurst_mission_7_1.lua
-- Source-derived from the local LandSandBoat mission script
-- (scripts/missions/windurst/7_1_The_Sixth_Ministry.lua) and data/missions.lua.
--
-- Copyright (c) 2026 Bates LLC. All rights reserved.

local G = require('core.guide')

G.register({
    name = "Windurst - The Sixth Ministry",
    author = 'Vanaguide',
    levels = '1+',
    desc = "Clear the canal oils and read the right tome for 700 rank points.",
    steps = [[
A Accept The Sixth Ministry from a Windurst gate guard.|MA|windurst,18|Z|240|POS|-230.63,184.05|NPC|Janshura-Rashura|N|Mission 18 is offered by Janshura-Rashura in Port Windurst, Zokima-Rokima in Windurst Walls, Mokyokyo in Windurst Waters, or Rakoh Buuma in Windurst Woods. This guide routes to Janshura-Rashura as the default. The ministers and cardians have extra scenes that change nothing.|
F Travel to Windurst Waters.|Z|238|
t Talk to Tosuka-Porika for the Optistery Ring.|KI|250|Z|238|POS|-26,103|NPC|Tosuka-Porika|N|Tosuka-Porika hands over the Optistery Ring key item.|
F Travel to Toraimarai Canal.|Z|169|
t Examine the slimy door to wake the four Hinge Oils.|Z|169|POS|132,-19|N|The door refuses while any oil stands. Defeat all four, then read the one true Tome of Magic; the other tomes are duds. The door scene after the read moves the mission on.|
K Defeat the four Hinge Oils.|Z|169|N|All four must fall; touching the door with any standing only gets a refusal.|
t Read the true Tome of Magic.|Z|169|N|Only one of the tomes answers while holding the ring; work through them until the scene plays.|
F Return to Windurst Waters.|Z|238|
T Report to Tosuka-Porika to complete the mission.|M|windurst,18|KI|251|Z|238|POS|-26,103|NPC|Tosuka-Porika|N|Tosuka-Porika takes the ring and the mission completes for 700 rank points plus the Blank Book of the Gods key item.|
]],
})
