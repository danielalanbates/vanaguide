-- Vanaguide :: guides/windurst_mission_2_2.lua
-- Source-derived from the local LandSandBoat mission script
-- (scripts/missions/windurst/2_2_A_Testing_Time.lua) and data/missions.lua.
--
-- Copyright (c) 2026 Bates LLC. All rights reserved.

local G = require('core.guide')

G.register({
    name = "Windurst - A Testing Time",
    author = 'Vanaguide',
    levels = '1+',
    desc = "Pass the Aurastery's hunting test: 30 kills inside one game day.",
    steps = [[
A Accept A Testing Time from a Windurst gate guard.|MA|windurst,4|Z|240|POS|-230.63,184.05|NPC|Janshura-Rashura|N|Mission 4 is offered by Janshura-Rashura in Port Windurst, Zokima-Rokima in Windurst Walls, Mokyokyo in Windurst Waters, or Rakoh Buuma in Windurst Woods. This guide routes to Janshura-Rashura as the default.|
F Travel to Windurst Waters.|Z|238|
t Talk to Moreno-Toeno inside the Aurastery, north side at L-6, and accept the test.|KI|38|Z|238|POS|169,159|NPC|Moreno-Toeno|N|Take the second option. Moreno-Toeno hands over the Creature Counter Magic Doll and the clock starts: one full Vana'diel day, about an hour of real time.|
F Travel to Tahrongi Canyon.|Z|117|
K Defeat at least 30 Tahrongi Canyon creatures before the day ends.|Z|117|N|Goblins, Yagudo, Crawlers, bees and beetles all count; anything in the canyon counts. Fewer than 30, or coming back late, fails the test and the doll is taken.|
F Return to Windurst Waters inside the same game day.|Z|238|
T Report to Moreno-Toeno for the assessment.|M|windurst,4|Z|238|POS|169,159|NPC|Moreno-Toeno|N|Come back in the last stretch of the day: too early and he sends you back out. With 30 or more kills the test passes for 300 rank points. On a fail, zone out and back, talk to him again, and retake the test; repeats hunt in Buburimu Peninsula instead on a two-day clock.|
]],
})
