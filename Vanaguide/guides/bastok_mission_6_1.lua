-- Vanaguide :: guides/bastok_mission_6_1.lua
-- Source-derived from the local LandSandBoat mission script
-- (scripts/missions/bastok/6_1_Return_of_the_Talekeeper.lua) and data/missions.lua.
--
-- Copyright (c) 2026 Bates LLC. All rights reserved.

local G = require('core.guide')

G.register({
    name = "Bastok - Return of the Talekeeper",
    author = 'Vanaguide',
    levels = '1+',
    desc = "Wake both Sphinxes in Altepa and bring the Moonpebble home.",
    steps = [[
A Accept Return of the Talekeeper from a Bastok gate guard.|MA|bastok,16|Z|235|POS|-361.9,-169.13|NPC|Cleades|N|Mission 16 is offered by Cleades in Bastok Markets, Rashid in Bastok Mines, Malduc in Metalworks, or Argus in Port Bastok. This guide routes to Cleades as the default.|
F Travel to Bastok Mines.|Z|234|
t Talk to Medicine Eagle.|Z|234|POS|-40,38|NPC|Medicine Eagle|N|Medicine Eagle points you at Drake Fang in Zeruhn Mines.|
F Travel to Zeruhn Mines.|Z|172|
t Talk to Drake Fang.|Z|172|POS|-74,58|NPC|Drake Fang|N|Drake Fang points you at the ??? in the Western Altepa Desert.|
F Travel to the Western Altepa Desert.|Z|125|
t Examine the ??? to wake both Sphinxes.|Z|125|POS|-325,-111|N|The Eastern and Western Sphinxes spawn claimed to you. Defeat both, then examine the ??? again for the Altepa Moonpebble key item; touching it before both are dead does nothing.|
K Defeat the Eastern and Western Sphinxes.|Z|125|N|Both must fall. If either despawns or goes unclaimed, examine the ??? again to respawn the pair.|
t Examine the ??? again for the Moonpebble.|KI|266|Z|125|POS|-325,-111|N|The second examine hands over the Altepa Moonpebble only once both Sphinxes are down.|
F Return to Bastok Mines.|Z|234|
T Bring the Moonpebble to Tall Mountain to complete the mission.|M|bastok,16|KI|266|Z|234|POS|71,-7|NPC|Tall Mountain|N|Tall Mountain takes the pebble and the mission completes for 650 rank points.|
]],
})
