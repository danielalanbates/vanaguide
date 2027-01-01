-- Vanaguide :: guides/sandoria_mission_3_2.lua
-- Source-derived from the local LandSandBoat mission script
-- (scripts/missions/sandoria/3_2_The_Crystal_Spring.lua) and data/missions.lua.
--
-- Copyright (c) 2026 Bates LLC. All rights reserved.

local G = require('core.guide')

G.register({
    name = "San d'Oria - The Crystal Spring",
    author = 'Vanaguide',
    levels = '1+',
    desc = "Trade a Crystal Bass, then see Chalvatot. Repeats end at the guard.",
    steps = [[
A Accept The Crystal Spring from a San d'Oria gate guard.|MA|sandoria,11|Z|230|POS|93.42,-57.35|NPC|Ambrotien|N|Mission 11 is offered by Ambrotien or Endracion in Southern San d'Oria and Grilau in Northern San d'Oria. This guide routes to Ambrotien as the default.|
t Bring one Crystal Bass.|Z|230|N|The mission script does not say where to get one. One exact fish is the whole requirement.|
U Trade the Crystal Bass to a gate guard.|Z|230|POS|93.42,-57.35|NPC|Ambrotien|N|The trade must match one fish exactly. On a repeat this finishes the mission right away; first-timers walk on to the Chateau.|
F Walk from Northern San d'Oria into Chateau d'Oraguille for the first-run cutscene.|Z|233|N|Only on the first run: the zone-in scene plays as you enter the Chateau.|
T Talk to Chalvatot in the Chateau to complete the mission.|M|sandoria,11|Z|233|POS|-105,72|NPC|Chalvatot|N|Chalvatot closes the first run for 400 rank points.|
]],
})
