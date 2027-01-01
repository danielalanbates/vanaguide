-- Vanaguide :: guides/sandoria_mission_2_2.lua
-- Source-derived from the local LandSandBoat mission script
-- (scripts/missions/sandoria/2_2_The_Davoi_Report.lua) and data/missions.lua.
--
-- Copyright (c) 2026 Bates LLC. All rights reserved.

local G = require('core.guide')

G.register({
    name = "San d'Oria - The Davoi Report",
    author = 'Vanaguide',
    levels = '1+',
    desc = "Recover the lost document in Davoi and earn 350 rank points.",
    steps = [[
A Accept The Davoi Report from a San d'Oria gate guard.|MA|sandoria,4|Z|230|POS|93.42,-57.35|NPC|Ambrotien|N|Mission 4 is offered by Ambrotien or Endracion in Southern San d'Oria and Grilau in Northern San d'Oria. This guide routes to Ambrotien as the default.|
F Travel to Davoi.|Z|149|
t Talk to Zantaviat to learn about the missing report.|Z|149|POS|215,-10|NPC|Zantaviat|N|Zantaviat sends you after the Lost Document; nothing changes hands yet.|
t Search the unmarked spot in the northeast for the Lost Document.|KI|103|Z|149|POS|211,-104|N|The mission script grants the Lost Document key item to anyone examining the spot around these coordinates.|
t Bring the Lost Document back to Zantaviat.|KI|44|Z|149|POS|215,-10|NPC|Zantaviat|N|Zantaviat takes the Lost Document and hands over the Temple Knights' Davoi Report key item.|
F Return to Northern San d'Oria.|Z|231|
T Examine the Papal Chambers door to complete the mission.|M|sandoria,4|KI|44|Z|231|POS|131,122|N|The door takes the Temple Knights' Davoi Report and the mission completes for 350 rank points. The gate guards only close repeats: Ambrotien or Endracion in the south, Grilau in the north.|
]],
})
