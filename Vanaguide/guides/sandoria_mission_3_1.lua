-- Vanaguide :: guides/sandoria_mission_3_1.lua
-- Source-derived from the local LandSandBoat mission script
-- (scripts/missions/sandoria/3_1_Infiltrate_Davoi.lua) and data/missions.lua.
--
-- Copyright (c) 2026 Bates LLC. All rights reserved.

local G = require('core.guide')

G.register({
    name = "San d'Oria - Infiltrate Davoi",
    author = 'Vanaguide',
    levels = '1+',
    desc = "First run: carry Quemaricond's report home. Repeats: crack three block codes.",
    steps = [[
A Accept Infiltrate Davoi from a San d'Oria gate guard.|MA|sandoria,10|Z|230|POS|93.42,-57.35|NPC|Ambrotien|N|Mission 10 is offered by Ambrotien or Endracion in Southern San d'Oria and Grilau in Northern San d'Oria. This guide routes to Ambrotien as the default.|
F Travel to Chateau d'Oraguille.|Z|233|
t Examine the Prince Royal's door and play the scene.|Z|233|POS|-38,73|N|The door briefs you for the infiltration. On repeats this step is skipped: start at Zantaviat in Davoi instead.|
F Travel to Davoi.|Z|149|N|The zone-in scene drops you inside on the first run.|
t Talk to Quemaricond for the Royal Knights' report.|KI|237|Z|149|POS|23,-23|NPC|Quemaricond|N|Quemaricond hands over the Royal Knights' Davoi Report key item.|
F Return to Chateau d'Oraguille.|Z|233|
T Examine the Prince Royal's door to complete the mission.|M|sandoria,10|KI|237|Z|233|POS|-38,73|N|The door takes the report. First completion pays 400 rank points; repeats pay 300 and run a different route: Zantaviat, then the East, South and North block codes in any order, back to Zantaviat, and any gate guard closes it.|
F Travel to Davoi for a repeat run.|Z|149|N|Only for repeats. First-timers finish above.|
t Talk to Zantaviat to start the code hunt.|Z|149|POS|215,-10|NPC|Zantaviat|N|Zantaviat points you at three unmarked spots around Davoi.|
t Examine the East block spot.|KI|104|Z|149|POS|294,-28|N|The script grants the East Block Code to anyone examining the spot around these coordinates.|
t Examine the South block spot.|KI|105|Z|149|POS|335.5,-136|N|The script grants the South Block Code to anyone examining the spot around these coordinates.|
t Examine the North block spot.|KI|106|Z|149|POS|163,-18|N|The script grants the North Block Code to anyone examining the spot around these coordinates.|
t Bring all three codes back to Zantaviat.|Z|149|POS|215,-10|NPC|Zantaviat|N|Zantaviat takes the three codes; any order of the three spots works.|
F Return to San d'Oria.|Z|230|
T Report to a gate guard to complete the repeat.|M|sandoria,10|Z|230|POS|93.42,-57.35|NPC|Ambrotien|N|Ambrotien in the south, Endracion in the south, or Grilau in the north all close the repeat for 300 rank points.|
]],
})
