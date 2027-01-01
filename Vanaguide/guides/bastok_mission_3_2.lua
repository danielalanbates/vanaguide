-- Vanaguide :: guides/bastok_mission_3_2.lua
-- Source-derived from the local LandSandBoat mission script
-- (scripts/missions/bastok/3_2_To_the_Forsaken_Mines.lua) and data/missions.lua.
--
-- Copyright (c) 2026 Bates LLC. All rights reserved.

local G = require('core.guide')

G.register({
    name = "Bastok - To the Forsaken Mines",
    author = 'Vanaguide',
    levels = '1+',
    desc = "Pop Blind Moby in Gusgen Mines and trade its glocolite for 400 rank points.",
    steps = [[
A Accept To the Forsaken Mines from a Bastok gate guard.|MA|bastok,11|Z|235|POS|-361.9,-169.13|NPC|Cleades|N|Mission 11 is offered by Cleades in Bastok Markets, Rashid in Bastok Mines, Malduc in Metalworks, or Argus in Port Bastok. This guide routes to Cleades as the default.|
F Travel to Bastok Mines.|Z|234|
t Talk to Davyad for the background.|Z|234|POS|83,30|NPC|Davyad|N|Davyad's scene is optional and changes nothing; the trade below is what counts.|
t Bring one Slice of Hare Meat.|Z|234|N|The mission script does not say where to get one. Carry it, not the finished glocolite: the ??? only takes the meat.|
F Travel to Gusgen Mines.|Z|196|
t Examine the ??? with fresh monster tracks and trade it the meat.|Z|196|POS|206,-101|N|Trading one Slice of Hare Meat to the ??? pops Blind Moby for 3 minutes, as long as you are not already holding a Chunk of Glocolite.|
K Defeat Blind Moby and take the Chunk of Glocolite.|Z|196|N|The glocolite comes out of this fight; the script does not spell out the drop.|
F Return to Bastok.|Z|235|
T Trade the Chunk of Glocolite to a gate guard to complete the mission.|M|bastok,11|Z|235|POS|-361.9,-169.13|NPC|Cleades|N|Cleades, Rashid, Malduc and Argus all close it for 400 rank points.|
]],
})
