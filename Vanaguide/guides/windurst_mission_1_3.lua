-- Vanaguide :: guides/windurst_mission_1_3.lua
-- Source-derived from the local LandSandBoat mission script
-- (scripts/missions/windurst/1_3_The_Price_of_Peace.lua) and data/missions.lua.
--
-- Copyright (c) 2026 Bates LLC. All rights reserved.

local G = require('core.guide')

G.register({
    name = "Windurst - The Price of Peace",
    author = 'Vanaguide',
    levels = '1+',
    desc = "Carry food and drink to the Yagudo of Giddeus and reach rank 2.",
    steps = [[
A Accept The Price of Peace from a Windurst gate guard.|MA|windurst,2|Z|240|POS|-230.63,184.05|NPC|Janshura-Rashura|N|Mission 2 is offered by Janshura-Rashura in Port Windurst, Zokima-Rokima in Windurst Walls, Mokyokyo in Windurst Waters, or Rakoh Buuma in Windurst Woods. This guide routes to Janshura-Rashura as the default.|
F Travel to Windurst Waters.|Z|238|
t Climb to the Rhinostery roof and talk to Leepe-Hoppe.|KI|17|Z|238|POS|13,-197|NPC|Leepe-Hoppe|N|Leepe-Hoppe hands over two key items at once: the Food Offering and the Drink Offering. Both ride in the same step.|
F Travel to Giddeus.|Z|145|
t Give the Food Offering to Laa Mozi.|KI|17|Z|145|POS|-22,148|NPC|Laa Mozi|N|Laa Mozi takes the Food Offering; one offering down, one to go.|
t Give the Drink Offering to Ghoo Pakya.|KI|18|Z|145|POS|-139,147|NPC|Ghoo Pakya|N|Ghoo Pakya takes the Drink Offering. Either Yagudo can be visited first; the mission moves on once both offerings are gone.|
F Return to Windurst Waters.|Z|238|
t Walk into the Waters until the cutscene plays, then talk to Mokyokyo.|M|windurst,2|Z|238|POS|-55,227|NPC|Mokyokyo|N|Entering the Waters fires the follow-up scene on its own. Any gate guard closes the mission out; Mokyokyo is the closest. Reward: 1,000 gil and rank 2.|
]],
})
