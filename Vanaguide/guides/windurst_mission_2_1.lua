-- Vanaguide :: guides/windurst_mission_2_1.lua
-- Source-derived from the local LandSandBoat mission script
-- (scripts/missions/windurst/2_1_Lost_for_Words.lua) and data/missions.lua.
--
-- Copyright (c) 2026 Bates LLC. All rights reserved.

local G = require('core.guide')

G.register({
    name = "Windurst - Lost for Words",
    author = 'Vanaguide',
    levels = '1+',
    desc = "Dig a Lapis Coral out of the Maze of Shakhrami for 300 rank points.",
    steps = [[
A Accept Lost for Words from a Windurst gate guard.|MA|windurst,3|Z|240|POS|-230.63,184.05|NPC|Janshura-Rashura|N|Mission 3 is offered by Janshura-Rashura in Port Windurst, Zokima-Rokima in Windurst Walls, Mokyokyo in Windurst Waters, or Rakoh Buuma in Windurst Woods. This guide routes to Janshura-Rashura as the default.|
F Travel to Windurst Waters.|Z|238|
t Talk to Tosuka-Porika at the Optistery, north side near Home Point 1.|Z|238|POS|-26,103|NPC|Tosuka-Porika|N|Tosuka-Porika points you at Nanaa Mihgo in Windurst Woods.|
F Travel to Windurst Woods.|Z|241|
t Listen to Nanaa Mihgo near Home Point 1 and accept the Lapis Monocle.|KI|88|Z|241|POS|62,240|NPC|Nanaa Mihgo|N|Choose to listen; refusing grants nothing and the mission stalls. Nanaa Mihgo hands over the Lapis Monocle and the dig site is one of the first eight Fossil Rocks, picked at random for you.|
F Travel to the Maze of Shakhrami.|Z|198|
t Examine Fossil Rocks until one yields the Lapis Coral.|KI|68|Z|198|POS|17,184|N|Only the first eight rocks belong to the dig and only your assigned one pays out; the rest are duds. Work through them until the Lapis Coral key item arrives.|
F Return to Windurst Woods.|Z|241|
t Bring the Lapis Coral back to Nanaa Mihgo.|KI|67|Z|241|POS|62,240|NPC|Nanaa Mihgo|N|Nanaa Mihgo takes the Lapis Coral and the Lapis Monocle and hands over the Hideout Key.|
F Enter the Inner Horutoto Ruins through the East Sarutabaruta tower at J-7.|Z|192|
t Examine the sealed door inside.|Z|192|N|The Hideout Key is consumed and the way on opens.|
F Travel to Windurst Walls.|Z|239|
t Examine the Mahogany Door of the House of the Hero at G-3, near Home Point 1.|Z|239|POS|-26,260|N|The door answers and the mission moves to its close.|
F Return to Windurst Waters.|Z|238|
T Report to Tosuka-Porika to complete the mission.|M|windurst,3|Z|238|POS|-26,103|NPC|Tosuka-Porika|N|Tosuka-Porika closes the mission for 300 rank points.|
]],
})
