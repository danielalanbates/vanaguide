-- Vanaguide :: guides/bastok_mission_6_2.lua
-- Source-derived from the local LandSandBoat mission script
-- (scripts/missions/bastok/6_2_The_Pirates_Cove.lua) and data/missions.lua.
--
-- Copyright (c) 2026 Bates LLC. All rights reserved.

local G = require('core.guide')

G.register({
    name = "Bastok - The Pirate's Cove",
    author = 'Vanaguide',
    levels = '1+',
    desc = "Pop the Cauldron pair for a Frag Rock and come home Rank 7.",
    steps = [[
A Accept The Pirate's Cove from a Bastok gate guard.|MA|bastok,17|Z|235|POS|-361.9,-169.13|NPC|Cleades|N|Mission 17 is offered by Cleades in Bastok Markets, Rashid in Bastok Mines, Malduc in Metalworks, or Argus in Port Bastok. This guide routes to Cleades as the default.|
F Travel to the Metalworks.|Z|237|
t Talk to Naji.|Z|237|POS|66.9,-4.6|NPC|Naji|N|Naji points you at Gilgamesh in Norg.|
F Travel to Norg.|Z|252|
t Talk to Gilgamesh.|Z|252|POS|122.5,-12|NPC|Gilgamesh|N|Gilgamesh wants proof from Ifrit's Cauldron before he talks business.|
F Travel to Ifrit's Cauldron.|Z|205|
t Trade one Chunk of Adaman Ore to the ??? to pop the pair.|Z|205|POS|171,-25|N|The script does not say where to get the ore. Salamander and Magma appear; Magma comes claimed and Salamander turns on you.|
K Defeat Salamander and Magma.|Z|205|N|Bring what they drop: one Frag Rock goes back to Gilgamesh. The script does not spell out the drop.|
U Trade one Frag Rock to Gilgamesh.|Z|252|POS|122.5,-12|NPC|Gilgamesh|N|The trade must match exactly one Frag Rock; Gilgamesh's scene moves the mission to its close.|
F Return to the Metalworks.|Z|237|
T Report to Naji to complete the mission.|M|bastok,17|Z|237|POS|66.9,-4.6|NPC|Naji|N|Naji closes the mission for Rank 7 and 40,000 gil.|
]],
})
