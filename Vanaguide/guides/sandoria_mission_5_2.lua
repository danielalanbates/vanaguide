-- Vanaguide :: guides/sandoria_mission_5_2.lua
-- Source-derived from the local LandSandBoat mission script
-- (scripts/missions/sandoria/5_2_The_Shadow_Lord.lua) and data/missions.lua.
--
-- Copyright (c) 2026 Bates LLC. All rights reserved.

local G = require('core.guide')

G.register({
    name = "San d'Oria - The Shadow Lord",
    author = 'Vanaguide',
    levels = '1+',
    desc = "Face the Shadow Lord in the Throne Room and come home Rank 6.",
    steps = [[
A Accept The Shadow Lord from a San d'Oria gate guard.|MA|sandoria,15|Z|230|POS|93.42,-57.35|NPC|Ambrotien|N|Mission 15 is offered by Ambrotien or Endracion in Southern San d'Oria and Grilau in Northern San d'Oria. This guide routes to Ambrotien as the default.|
F Travel to Chateau d'Oraguille.|Z|233|
t Talk to Halver.|Z|233|POS|2,0|NPC|Halver|N|Halver's briefing is the whole requirement for the doors ahead.|
t Examine the Prince Royal's door.|Z|233|POS|-38,73|N|The door scene moves the mission to the fight. The Great Hall door holds an optional scene after completion.|
F Travel to the Throne Room.|Z|165|
t Examine the palace door.|Z|165|POS|-111,0|N|The door scene moves the mission to the fight.|
t Win the Shadow Lord battlefield.|KI|74|Z|165|N|The win drops you back in the room; zone out and back in for the follow-up scene, which hands over the Shadow Fragment key item.|
F Return to Chateau d'Oraguille.|Z|233|
T Bring the Shadow Fragment to Halver to complete the mission.|M|sandoria,15|KI|74|Z|233|POS|2,0|NPC|Halver|N|Halver takes the fragment and the mission completes for Rank 6 and 20,000 gil. The win also opens the Zilart mission line if it is not open yet.|
]],
})
