-- Vanaguide :: guides/windurst_mission_3_3.lua
-- Source-derived from the local LandSandBoat mission script
-- (scripts/missions/windurst/3_3_A_New_Journey.lua) and data/missions.lua.
--
-- Copyright (c) 2026 Bates LLC. All rights reserved.

local G = require('core.guide')

G.register({
    name = "Windurst - A New Journey",
    author = 'Vanaguide',
    levels = '1+',
    desc = "Trade the summons for the ambassador's letter and come home Rank 4.",
    steps = [[
A Accept A New Journey from a Windurst gate guard.|MA|windurst,12|Z|240|POS|-230.63,184.05|NPC|Janshura-Rashura|N|Mission 12 is offered by Janshura-Rashura in Port Windurst, Zokima-Rokima in Windurst Walls, Mokyokyo in Windurst Waters, or Rakoh Buuma in Windurst Woods. You receive the Star Crested Summons key item with the mission. This guide routes to Janshura-Rashura as the default.|
F Enter Heavens Tower in Windurst Walls.|Z|242|
t Examine the Vestal Chamber door and trade the summons for the letter.|KI|30|Z|242|POS|0,37|N|The door takes the Star Crested Summons and hands over the Letter to the Ambassador. Kupipi points the way until the scene plays; the Sibyl Guards have extra scenes that change nothing.|
F Travel to Ru'Lude Gardens in Jeuno.|Z|243|
t Talk to Pakh Jatalfih at the Windurst embassy.|Z|243|POS|34,-35|NPC|Pakh Jatalfih|N|Pakh Jatalfih takes the letter and sends you to Lower Delkfutt's Tower.|
F Travel to Lower Delkfutt's Tower.|Z|184|
t Trade one Delkfutt Key to the Cermet Door.|KI|1111|Z|184|POS|636,59|N|The script does not say where to get the key. Trading it turns it into the Delkfutt Key key item; examining the door while holding the key item works the same.|
F Return to Ru'Lude Gardens.|Z|243|
t Talk to Pakh Jatalfih, then examine the embassy door to finish.|M|windurst,12|Z|243|POS|34,-35|NPC|Pakh Jatalfih|N|Pakh Jatalfih's scene plays first; the embassy door scene closes the mission for Rank 4 and 5,000 gil.|
]],
})
