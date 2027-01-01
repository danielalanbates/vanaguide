-- Vanaguide :: guides/sandoria_mission_3_3.lua
-- Source-derived from the local LandSandBoat mission script
-- (scripts/missions/sandoria/3_3_Appointment_to_Jeuno.lua) and data/missions.lua.
--
-- Copyright (c) 2026 Bates LLC. All rights reserved.

local G = require('core.guide')

G.register({
    name = "San d'Oria - Appointment to Jeuno",
    author = 'Vanaguide',
    levels = '1+',
    desc = "Carry the king's letter to Jeuno and come home Rank 4.",
    steps = [[
A Accept Appointment to Jeuno from a San d'Oria gate guard.|MA|sandoria,12|Z|230|POS|93.42,-57.35|NPC|Ambrotien|N|Mission 12 is offered by Ambrotien or Endracion in Southern San d'Oria and Grilau in Northern San d'Oria. This guide routes to Ambrotien as the default.|
F Travel to Chateau d'Oraguille.|Z|233|
t Talk to Halver.|Z|233|POS|2,0|NPC|Halver|N|Halver grants you the audience; Arsha and Chupaile have extra scenes that change nothing.|
t Examine the Great Hall door for the letter.|KI|30|Z|233|POS|0,13|N|The door hands over the Letter to the Ambassador.|
F Travel to Ru'Lude Gardens in Jeuno.|Z|243|
t Talk to Nelcabrit at the San d'Orian embassy.|Z|243|POS|-32,-49|NPC|Nelcabrit|N|Nelcabrit takes the letter and sends you to Lower Delkfutt's Tower.|
F Travel to Lower Delkfutt's Tower.|Z|184|
t Trade one Delkfutt Key to the Cermet Door.|KI|1111|Z|184|POS|636,20|N|The script does not say where to get the key. Trading it turns it into the Delkfutt Key key item; examining the door while holding the key item works the same.|
F Return to Ru'Lude Gardens.|Z|243|
t Talk to Nelcabrit, then examine the embassy door to finish.|M|sandoria,12|Z|243|POS|-32,-49|NPC|Nelcabrit|N|Nelcabrit's scene plays first; the embassy door scene closes the mission for Rank 4 and 5,000 gil.|
]],
})
