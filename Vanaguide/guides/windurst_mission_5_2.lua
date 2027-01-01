-- Vanaguide :: guides/windurst_mission_5_2.lua
-- Source-derived from the local LandSandBoat mission script
-- (scripts/missions/windurst/5_2_The_Shadow_Awaits.lua) and data/missions.lua.
--
-- Copyright (c) 2026 Bates LLC. All rights reserved.

local G = require('core.guide')

G.register({
    name = "Windurst - The Shadow Awaits",
    author = 'Vanaguide',
    levels = '1+',
    desc = "Face the Shadow Lord in the Throne Room and come home Rank 6.",
    steps = [[
A Accept The Shadow Awaits from a Windurst gate guard.|MA|windurst,15|Z|240|POS|-230.63,184.05|NPC|Janshura-Rashura|N|Mission 15 is offered by Janshura-Rashura in Port Windurst, Zokima-Rokima in Windurst Walls, Mokyokyo in Windurst Waters, or Rakoh Buuma in Windurst Woods. You receive the Star Crested Summons with it. This guide routes to Janshura-Rashura as the default.|
F Enter Heavens Tower in Windurst Walls.|Z|242|
t Examine the Vestal Chamber door with the summons held.|Z|242|POS|0,37|N|The door takes the summons and grants the Star-Ordaned Warrior title; Zubaba's scenes on either side change nothing.|
F Travel to the Throne Room.|Z|165|
t Examine the palace door.|Z|165|POS|-111,0|N|The door scene moves the mission to the fight.|
t Win the Shadow Lord battlefield.|KI|74|Z|165|N|The win drops you back in the room; zone out and back in for the follow-up scene, which hands over the Shadow Fragment key item.|
F Return to Heavens Tower.|Z|242|N|The tower zone-in plays a return scene on the way to the door.|
T Bring the Shadow Fragment to the Vestal Chamber door to complete the mission.|M|windurst,15|KI|74|Z|242|POS|0,37|N|The door takes the fragment and the mission completes for Rank 6 and 20,000 gil. The win also opens the Zilart mission line if it is not open yet.|
]],
})
