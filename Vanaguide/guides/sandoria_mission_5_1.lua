-- Vanaguide :: guides/sandoria_mission_5_1.lua
-- Source-derived from the local LandSandBoat mission script
-- (scripts/missions/sandoria/5_1_The_Ruins_of_FeiYin.lua) and data/missions.lua.
--
-- Copyright (c) 2026 Bates LLC. All rights reserved.

local G = require('core.guide')

G.register({
    name = "San d'Oria - The Ruins of Fei'Yin",
    author = 'Vanaguide',
    levels = '1+',
    desc = "Take the New Fei'Yin Seal north and come back with the Burnt Seal.",
    steps = [[
A Accept The Ruins of Fei'Yin from a San d'Oria gate guard.|MA|sandoria,14|Z|230|POS|93.42,-57.35|NPC|Ambrotien|N|Mission 14 needs Rank 5 plus the Message to Jeuno key item, and is offered by Ambrotien or Endracion in Southern San d'Oria and Grilau in Northern San d'Oria. This guide routes to Ambrotien as the default. Walking into the Chateau first without accepting shelves the mission instead; the gate guards re-offer it.|
F Travel to Chateau d'Oraguille.|Z|233|
t Talk to Halver and take the seal.|KI|72|Z|233|POS|2,0|NPC|Halver|N|Halver hands over the New Fei'Yin Seal. Ambrotien, Endracion and Grilau have extra scenes that change nothing, and the optional Chateau scenes with Curilla, Rahal and the Prince Royal's door play after completion.|
F Travel to Fei'Yin.|Z|204|
t Zone in and watch the scene.|Z|204|N|The zone-in scene plays on entry and moves the mission on.|
F Travel to Qu'Bia Arena.|Z|206|
t Win the Rank 5 mission battlefield.|KI|73|Z|206|N|The win trades the New Fei'Yin Seal for the Burnt Seal key item.|
F Return to Chateau d'Oraguille.|Z|233|
T Bring the Burnt Seal to Halver to complete the mission.|M|sandoria,14|KI|73|Z|233|POS|2,0|NPC|Halver|N|Halver takes the Burnt Seal and the mission completes for 400 rank points.|
]],
})
