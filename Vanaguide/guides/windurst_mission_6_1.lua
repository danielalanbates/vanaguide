-- Vanaguide :: guides/windurst_mission_6_1.lua
-- Source-derived from the local LandSandBoat mission script
-- (scripts/missions/windurst/6_1_Full_Moon_Fountain.lua) and data/missions.lua.
--
-- Copyright (c) 2026 Bates LLC. All rights reserved.

local G = require('core.guide')

G.register({
    name = "Windurst - Full Moon Fountain",
    author = 'Vanaguide',
    levels = '1+',
    desc = "Clear the four Jacks in Outer Horutoto and reach the fountain.",
    steps = [[
A Accept Full Moon Fountain from a Windurst gate guard.|MA|windurst,16|Z|240|POS|-230.63,184.05|NPC|Janshura-Rashura|N|Mission 16 is offered by Janshura-Rashura in Port Windurst, Zokima-Rokima in Windurst Walls, Mokyokyo in Windurst Waters, or Rakoh Buuma in Windurst Woods. This guide routes to Janshura-Rashura as the default.|
F Travel to Port Windurst.|Z|240|
t Talk to Hakkuru-Rinkuru for the Southwestern Star Charm.|KI|248|Z|240|POS|-111,101|NPC|Hakkuru-Rinkuru|N|Hakkuru-Rinkuru hands over the Southwestern Star Charm. Kuroido-Moido has an extra scene that changes nothing.|
F Travel to the Outer Horutoto Ruins.|Z|194|
t Examine the Magical Gizmo to wake the four Jacks.|Z|194|POS|-291,-659|N|The Jacks of Batons, Coins, Cups and Swords spawn claimed to you. Defeating all four moves the mission on; the gizmo refuses while any Jack stands.|
K Defeat the Jacks of Batons, Coins, Cups and Swords.|Z|194|N|All four must fall. If any despawns or goes unclaimed, examine the gizmo again to respawn the set.|
t Examine the Magical Gizmo again with all four down.|Z|194|POS|-291,-659|N|The gizmo uses up the charm and the way to the fountain opens.|
F Enter the Full Moon Fountain to complete the mission.|M|windurst,16|Z|170|N|The zone-in scene closes the mission for 650 rank points.|
]],
})
