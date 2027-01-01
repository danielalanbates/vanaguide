-- Vanaguide :: guides/bastok_mission_2_1.lua
-- Source-derived from the local LandSandBoat mission script
-- (scripts/missions/bastok/2_1_The_Crystal_Line.lua) and data/missions.lua.
--
-- Copyright (c) 2026 Bates LLC. All rights reserved.

local G = require('core.guide')

G.register({
    name = "Bastok - The Crystal Line",
    author = 'Vanaguide',
    levels = '1+',
    desc = "Carry Cid's report across the Metalworks and earn 200 rank points.",
    steps = [[
A Accept The Crystal Line from a Bastok gate guard.|MA|bastok,3|Z|235|POS|-361.9,-169.13|NPC|Cleades|N|Mission 3 is offered by Cleades in Bastok Markets, Rashid in Bastok Mines, Malduc in Metalworks, or Argus in Port Bastok. This guide routes to Cleades as the default.|
F Travel to the Metalworks.|Z|237|
t Talk to Cid and take the first option.|Z|237|POS|-12.6,2.43|NPC|Cid|N|Cid hands you a random elemental crystal and sets the mission going. The crystal itself is a gift; the mission needs something else.|
U Trade one Faded Crystal to Cid and take the first option.|KI|12|Z|237|POS|-12.6,2.43|NPC|Cid|N|Bring one Faded Crystal; the mission script does not say where to get it. Cid takes it and hands back the C. L. Report key item.|
T Hand the report to Ayame to complete the mission.|M|bastok,3|KI|12|Z|237|POS|133,34|NPC|Ayame|N|Ayame takes the C. L. Report and the mission completes for 200 rank points. Talking to Naji in the Metalworks first plays an extra cutscene and changes nothing.|
]],
})
