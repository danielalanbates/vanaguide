-- Vanaguide :: guides/bastok_mission_5_1.lua
-- Source-derived from the local LandSandBoat mission script
-- (scripts/missions/bastok/5_1_Darkness_Rising.lua) and data/missions.lua.
--
-- Copyright (c) 2026 Bates LLC. All rights reserved.

local G = require('core.guide')

G.register({
    name = "Bastok - Darkness Rising",
    author = 'Vanaguide',
    levels = '1+',
    desc = "Take the New Fei'Yin Seal north and come back with the Burnt Seal.",
    steps = [[
A Accept Darkness Rising from a Bastok gate guard.|MA|bastok,14|Z|235|POS|-361.9,-169.13|NPC|Cleades|N|Mission 14 needs Rank 5 plus the Message to Jeuno key item, and is offered by Cleades in Bastok Markets, Rashid in Bastok Mines, Malduc in Metalworks, or Argus in Port Bastok. This guide routes to Cleades as the default. Declining Naji below sends you back to a gate guard to re-accept.|
F Travel to the Metalworks.|Z|237|
t Talk to Naji and take the first option.|KI|72|Z|237|POS|66.9,-4.6|NPC|Naji|N|Naji takes the Message to Jeuno and hands over the New Fei'Yin Seal. Any other answer shelves the mission; the gate guards re-offer it.|
F Travel to Fei'Yin.|Z|204|
t Zone in and watch the scene.|Z|204|N|The zone-in scene plays on entry and moves the mission on.|
F Travel to Qu'Bia Arena.|Z|206|
t Win the Rank 5 mission battlefield.|KI|73|Z|206|N|The win trades the New Fei'Yin Seal for the Burnt Seal key item.|
F Return to the Metalworks.|Z|237|
T Bring the Burnt Seal to Naji to complete the mission.|M|bastok,14|KI|73|Z|237|POS|66.9,-4.6|NPC|Naji|N|Naji takes the Burnt Seal and the mission completes for 600 rank points.|
]],
})
