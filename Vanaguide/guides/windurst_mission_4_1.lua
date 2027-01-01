-- Vanaguide :: guides/windurst_mission_4_1.lua
-- Source-derived from the local LandSandBoat mission script
-- (scripts/missions/windurst/4_1_Magicite.lua) and data/missions.lua.
--
-- Copyright (c) 2026 Bates LLC. All rights reserved.

local G = require('core.guide')

G.register({
    name = "Windurst - Magicite",
    author = 'Vanaguide',
    levels = '1+',
    desc = "Gather the three magicite stones and earn passage, Rank 5.",
    steps = [[
A Accept Magicite at the Windurst embassy in Ru'Lude Gardens.|MA|windurst,13|Z|243|POS|31,-22|N|The mission needs Rank 4 plus enough rank points first. Examine the embassy door and take any answer except cancel; the Archducal Audience Permit arrives with the mission. Pakh Jatalfih points the way until the scene plays.|
F Enter the Audience Chamber.|Z|243|POS|0,66|
t Talk to the chamberlain for the Letter to Aldo.|KI|22|Z|243|POS|0,66|N|The scene hands over the Letter to Aldo. Pakh Jatalfih at the embassy has extra scenes that change nothing.|
F Travel to Lower Jeuno.|Z|245|
t Talk to Aldo in the square and hand over the letter.|KI|45|Z|245|POS|20,-58|NPC|Aldo|N|Aldo takes the letter and returns the Silver Bell key item, unless you already carry one. Muckvix, Paya-Sabya and Geebeh around Jeuno offer an optional side scene about a Yagudo Torch; it is not needed for the stones.|
F Travel to the Altar Room.|Z|152|
t Examine the Magicite for the Orastone.|KI|16|Z|152|POS|-344,43|N|Any order works for the three stones; the last one plays an extra scene with Lion.|
F Travel to Monastic Cavern.|Z|150|
t Examine the Magicite for the Optistone.|KI|14|Z|150|POS|-160,8|N|Second stone down, one to go.|
F Travel to Qulun Dome.|Z|148|
t Examine the Magicite for the Aurastone.|KI|15|Z|148|POS|11,-81|N|All three stones ride together from here.|
F Return to the Audience Chamber in Ru'Lude Gardens.|Z|243|POS|0,66|
t Hand over all three magicites.|Z|243|POS|0,66|N|The chamber takes the stones. With an Airship Pass already held the reward is 20,000 gil instead of the pass; either way the wings title arrives too.|
F Return to the Windurst embassy.|Z|243|
T Report to Pakh Jatalfih to complete the mission.|M|windurst,13|KI|71|Z|243|POS|34,-35|NPC|Pakh Jatalfih|N|Pakh Jatalfih closes the mission for Rank 5, 10,000 gil, and the Message to Jeuno key item.|
]],
})
