-- Vanaguide :: guides/sandoria_mission_6_1.lua
-- Source-derived from the local LandSandBoat mission script
-- (scripts/missions/sandoria/6_1_Leautes_Last_Wishes.lua) and data/missions.lua.
--
-- Copyright (c) 2026 Bates LLC. All rights reserved.

local G = require('core.guide')

G.register({
    name = "San d'Oria - Leaute's Last Wishes",
    author = 'Vanaguide',
    levels = '1+',
    desc = "Earn the Dreamrose in Altepa and carry it home for Rank 6.",
    steps = [[
A Accept Leaute's Last Wishes from a San d'Oria gate guard.|MA|sandoria,16|Z|230|POS|93.42,-57.35|NPC|Ambrotien|N|Mission 16 is offered by Ambrotien or Endracion in Southern San d'Oria and Grilau in Northern San d'Oria. This guide routes to Ambrotien as the default.|
F Travel to Chateau d'Oraguille.|Z|233|
t Talk to Halver.|Z|233|POS|2,0|NPC|Halver|N|Halver sets the mission going.|
t Examine the Great Hall door.|Z|233|POS|0,13|N|The door scene points you at the Western Altepa Desert. Arsha and Chupaile have extra scenes that change nothing.|
F Travel to the Western Altepa Desert.|Z|125|
t Examine the Dreamrose and defeat its guardian.|Z|125|POS|-262.4,49.2|N|The first touch spawns Sabotender Enamorado claimed to you. Defeat it, then examine the Dreamrose again for the Dreamrose key item.|
K Defeat Sabotender Enamorado.|Z|125|N|The guardian must fall before the flower yields its key item.|
t Examine the Dreamrose again for the key item.|KI|268|Z|125|POS|-262.4,49.2|N|The second examine hands over the Dreamrose.|
F Return to Chateau d'Oraguille.|Z|233|
t Talk to Halver.|Z|233|POS|2,0|NPC|Halver|N|Halver sends you through the hall with the flower.|
t Walk into the hall with the Dreamrose to complete the mission.|M|sandoria,16|KI|270|Z|233|N|The hall scene takes the Dreamrose and the mission completes for 600 rank points plus the Piece of Paper key item.|
]],
})
