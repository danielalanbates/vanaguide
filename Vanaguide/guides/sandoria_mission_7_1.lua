-- Vanaguide :: guides/sandoria_mission_7_1.lua
-- Source-derived from the local LandSandBoat mission script
-- (scripts/missions/sandoria/7_1_Prestige_of_the_Papsque.lua) and data/missions.lua.
--
-- Copyright (c) 2026 Bates LLC. All rights reserved.

local G = require('core.guide')

G.register({
    name = "San d'Oria - Prestige of the Papsque",
    author = 'Vanaguide',
    levels = '1+',
    desc = "Take the Ancient Tablet in West Ronfaure home for 1,000 rank points.",
    steps = [[
A Accept Prestige of the Papsque from a San d'Oria gate guard.|MA|sandoria,18|Z|230|POS|93.42,-57.35|NPC|Ambrotien|N|Mission 18 is offered by Ambrotien or Endracion in Southern San d'Oria and Grilau in Northern San d'Oria. This guide routes to Ambrotien as the default.|
F Travel to Chateau d'Oraguille.|Z|233|
t Examine the Papal Chambers door.|Z|233|POS|131,122|N|The door scene sets the hunt in West Ronfaure.|
F Travel to West Ronfaure.|Z|100|
t Examine the ??? to pop Marauder Dvogzog.|Z|100|POS|-695,21|N|The Orc pops claimed. Defeat it, then examine the ??? again for the Ancient San d'Orian Tablet key item.|
K Defeat Marauder Dvogzog.|Z|100|N|The Orc must fall while the mission stands at this step; the second examine only pays out after the kill.|
t Examine the ??? again for the Ancient Tablet.|KI|283|Z|100|POS|-695,21|N|The second examine hands over the Ancient San d'Orian Tablet key item.|
F Return to Chateau d'Oraguille.|Z|233|
T Examine the Papal Chambers door to complete the mission.|M|sandoria,18|KI|283|Z|233|POS|131,122|N|The door takes the tablet and the mission completes for 1,000 rank points.|
]],
})
