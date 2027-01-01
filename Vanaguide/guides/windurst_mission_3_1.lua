-- Vanaguide :: guides/windurst_mission_3_1.lua
-- Source-derived from the local LandSandBoat mission script
-- (scripts/missions/windurst/3_1_To_Each_His_Own_Right.lua) and data/missions.lua.
--
-- Copyright (c) 2026 Bates LLC. All rights reserved.

local G = require('core.guide')

G.register({
    name = "Windurst - To Each His Own Right",
    author = 'Vanaguide',
    levels = '1+',
    desc = "Earn the Starways stairway: bauble, trap door, 450 rank points.",
    steps = [[
A Accept To Each His Own Right from a Windurst gate guard.|MA|windurst,10|Z|240|POS|-230.63,184.05|NPC|Janshura-Rashura|N|Mission 10 is offered by Janshura-Rashura in Port Windurst, Zokima-Rokima in Windurst Walls, Mokyokyo in Windurst Waters, or Rakoh Buuma in Windurst Woods. This guide routes to Janshura-Rashura as the default.|
F Enter Heavens Tower in Windurst Walls.|Z|242|
t Talk to Kupipi for the Starway Stairway Bauble.|KI|36|Z|242|POS|2,30|NPC|Kupipi|N|Kupipi hands over the bauble that opens the way up.|
t Talk to Rhy Epocan, then work the room.|Z|242|POS|2,14|NPC|Rhy Epocan|N|Rhy Epocan's scene points you at the ministry; the four Sibyl Guards around the tower have extra scenes that change nothing, as do the three ministers in the Woods.|
F Travel to Port Windurst.|Z|240|
t Talk to Hakkuru-Rinkuru.|Z|240|POS|-111,101|NPC|Hakkuru-Rinkuru|N|Hakkuru-Rinkuru confirms the way into Castle Oztroja.|
F Travel to Castle Oztroja.|Z|151|
t Work the trap door mechanism until the scene plays.|Z|151|POS|22.3,-14.3|N|Two mechanisms flank the sealed door; examining them opens it and fires the mission scene.|
F Return to Heavens Tower.|Z|242|
T Report to Rhy Epocan to complete the mission.|M|windurst,10|Z|242|POS|2,14|NPC|Rhy Epocan|N|Rhy Epocan closes the mission for 450 rank points.|
]],
})
