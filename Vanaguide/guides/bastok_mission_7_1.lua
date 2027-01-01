-- Vanaguide :: guides/bastok_mission_7_1.lua
-- Source-derived from the local LandSandBoat mission script
-- (scripts/missions/bastok/7_1_The_Final_Image.lua) and data/missions.lua.
--
-- Copyright (c) 2026 Bates LLC. All rights reserved.

local G = require('core.guide')

G.register({
    name = "Bastok - The Final Image",
    author = 'Vanaguide',
    levels = '1+',
    desc = "Bring Cid a Reinforced Cermet from Ro'Maeve for 700 rank points.",
    steps = [[
A Accept The Final Image from a Bastok gate guard.|MA|bastok,18|Z|235|POS|-361.9,-169.13|NPC|Cleades|N|Mission 18 is offered by Cleades in Bastok Markets, Rashid in Bastok Mines, Malduc in Metalworks, or Argus in Port Bastok. This guide routes to Cleades as the default.|
F Travel to the Metalworks.|Z|237|
t Talk to Cid.|Z|237|POS|-12,1|NPC|Cid|N|Cid sends you to the ??? in Ro'Maeve. The gate guards' extra lines change nothing.|
F Travel to Ro'Maeve.|Z|122|
t Examine the ??? to pop Mokkurkalfi.|Z|122|POS|102,-114|N|Mokkurkalfi and its twin appear claimed. Defeat the named one, then examine the ??? again for the Reinforced Cermet key item; the ??? hides again after the pop, so wait for it to return.|
K Defeat Mokkurkalfi.|Z|122|N|The named giant must fall while the mission stands at this step; its twin can go down with it.|
t Examine the ??? again for the Reinforced Cermet.|KI|289|Z|122|POS|102,-114|N|The second examine hands over the Reinforced Cermet key item.|
F Return to the Metalworks.|Z|237|
T Report to Cid to complete the mission.|M|bastok,18|KI|289|Z|237|POS|-12,1|NPC|Cid|N|Cid takes the cermet and the mission completes for 700 rank points.|
]],
})
