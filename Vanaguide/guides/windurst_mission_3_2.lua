-- Vanaguide :: guides/windurst_mission_3_2.lua
-- Source-derived from the local LandSandBoat mission script
-- (scripts/missions/windurst/3_2_Written_in_the_Stars.lua) and data/missions.lua.
--
-- Copyright (c) 2026 Bates LLC. All rights reserved.

local G = require('core.guide')

G.register({
    name = "Windurst - Written in the Stars",
    author = 'Vanaguide',
    levels = '1+',
    desc = "Carry the Charm of Light through the Gate of Light. Repeats need daggers.",
    steps = [[
A Accept Written in the Stars from a Windurst gate guard.|MA|windurst,11|Z|240|POS|-230.63,184.05|NPC|Janshura-Rashura|N|Mission 11 is offered by Janshura-Rashura in Port Windurst, Zokima-Rokima in Windurst Walls, Mokyokyo in Windurst Waters, or Rakoh Buuma in Windurst Woods. This guide routes to Janshura-Rashura as the default.|
F Enter Heavens Tower in Windurst Walls.|Z|242|
t Talk to Zubaba for the Charm of Light.|KI|66|Z|242|POS|15,18|NPC|Zubaba|N|Zubaba hands over the Charm of Light key item. On repeats Zubaba instead asks for three Rusty Daggers; the script does not say where, and trading exactly three finishes the mission right away.|
F Enter the Inner Horutoto Ruins through the East Sarutabaruta tower at J-7.|Z|192|
t Examine the Gate of Light.|Z|192|POS|-331,139|N|The gate uses up the Charm of Light key item.|
F Return to Heavens Tower.|Z|242|
T Report to Zubaba to complete the mission.|M|windurst,11|Z|242|POS|15,18|NPC|Zubaba|N|Zubaba closes the mission for 500 rank points on the first completion, 400 on repeats.|
]],
})
