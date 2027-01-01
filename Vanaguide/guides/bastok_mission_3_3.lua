-- Vanaguide :: guides/bastok_mission_3_3.lua
-- Source-derived from the local LandSandBoat mission script
-- (scripts/missions/bastok/3_3_Jeuno.lua) and data/missions.lua.
--
-- Copyright (c) 2026 Bates LLC. All rights reserved.

local G = require('core.guide')

G.register({
    name = "Bastok - Jeuno",
    author = 'Vanaguide',
    levels = '1+',
    desc = "Carry Bastok's letter to Jeuno and come home Rank 4.",
    steps = [[
A Accept Jeuno from a Bastok gate guard.|MA|bastok,12|Z|235|POS|-361.9,-169.13|NPC|Cleades|N|Mission 12 is offered by Cleades in Bastok Markets, Rashid in Bastok Mines, Malduc in Metalworks, or Argus in Port Bastok. This guide routes to Cleades as the default.|
F Travel to the Metalworks.|Z|237|
t Talk to Lucius and take the letter.|KI|30|Z|237|POS|60,-42.3|NPC|Lucius|N|Lucius hands over the Letter to the Ambassador.|
F Travel to Ru'Lude Gardens in Jeuno.|Z|243|
t Talk to Goggehn at the Bastok embassy.|Z|243|POS|3,-76|NPC|Goggehn|N|Goggehn takes the letter and sends you to Lower Delkfutt's Tower.|
F Travel to Lower Delkfutt's Tower.|Z|184|
t Trade one Delkfutt Key to the Cermet Door.|KI|1111|Z|184|POS|596,-19|N|The script does not say where to get the key. Trading it turns it into the Delkfutt Key key item; examining the door while holding the key item works the same.|
F Return to Ru'Lude Gardens.|Z|243|
T Examine the embassy door near Goggehn to complete the mission.|M|bastok,12|Z|243|N|The door scene closes the mission for Rank 4 and 5,000 gil.|
]],
})
