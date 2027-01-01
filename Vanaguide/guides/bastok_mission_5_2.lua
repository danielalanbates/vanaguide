-- Vanaguide :: guides/bastok_mission_5_2.lua
-- Source-derived from the local LandSandBoat mission script
-- (scripts/missions/bastok/5_2_Xarcabard_Land_of_Truths.lua) and data/missions.lua.
--
-- Copyright (c) 2026 Bates LLC. All rights reserved.

local G = require('core.guide')

G.register({
    name = "Bastok - Xarcabard, Land of Truths",
    author = 'Vanaguide',
    levels = '1+',
    desc = "Face the Shadow Lord in the Throne Room and come home Rank 6.",
    steps = [[
A Accept Xarcabard, Land of Truths from a Bastok gate guard.|MA|bastok,15|Z|235|POS|-361.9,-169.13|NPC|Cleades|N|Mission 15 is offered by Cleades in Bastok Markets, Rashid in Bastok Mines, Malduc in Metalworks, or Argus in Port Bastok. This guide routes to Cleades as the default. The guards' directions point you at Karst.|
F Travel to the Metalworks.|Z|237|
t Talk to Karst in the President's Office.|Z|237|POS|106,0|NPC|Karst|N|Karst's briefing is the whole requirement for the Throne Room door.|
F Travel to the Throne Room.|Z|165|
t Examine the palace door.|Z|165|POS|-111,0|N|The door scene moves the mission to the fight.|
t Win the Shadow Lord battlefield.|KI|74|Z|165|N|The win drops you back in the room; zone out and back in for the follow-up scene, which hands over the Shadow Fragment key item.|
F Return to the Metalworks.|Z|237|
t Examine the President's Office door with the fragment.|M|bastok,15|KI|74|Z|237|POS|92,0|N|The door scene closes the mission for Rank 6 and 20,000 gil. The win also opens the Zilart mission line if it is not open yet.|
]],
})
