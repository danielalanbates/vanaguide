-- Vanaguide :: guides/windurst_mission_5_1.lua
-- Source-derived from the local LandSandBoat mission script
-- (scripts/missions/windurst/5_1_The_Final_Seal.lua) and data/missions.lua.
--
-- Copyright (c) 2026 Bates LLC. All rights reserved.

local G = require('core.guide')

G.register({
    name = "Windurst - The Final Seal",
    author = 'Vanaguide',
    levels = '1+',
    desc = "Take the New Fei'Yin Seal north and come back with the Burnt Seal.",
    steps = [[
A Accept The Final Seal at the Vestal Chamber door in Heavens Tower.|MA|windurst,14|Z|242|POS|0,37|N|Mission 14 needs Rank 5 plus the Message to Jeuno key item. Examine the door and take the first option; the New Fei'Yin Seal arrives with the mission and the message is taken. The gate guards only point the way.|
F Travel to Fei'Yin.|Z|204|
t Zone in and watch the scene.|Z|204|N|The zone-in scene plays on entry and moves the mission on.|
F Travel to Qu'Bia Arena.|Z|206|
t Win the Rank 5 mission battlefield.|KI|73|Z|206|N|The win trades the New Fei'Yin Seal for the Burnt Seal key item.|
F Return to Heavens Tower.|Z|242|
T Bring the Burnt Seal to the Vestal Chamber door to complete the mission.|M|windurst,14|KI|73|Z|242|POS|0,37|N|The door takes the Burnt Seal and the mission completes for 600 rank points.|
]],
})
