-- Vanaguide :: guides/windurst_mission_6_2.lua
-- Source-derived from the local LandSandBoat mission script
-- (scripts/missions/windurst/6_2_Saintly_Invitation.lua) and data/missions.lua.
--
-- Copyright (c) 2026 Bates LLC. All rights reserved.

local G = require('core.guide')

G.register({
    name = "Windurst - Saintly Invitation",
    author = 'Vanaguide',
    levels = '1+',
    desc = "Win the Balga contest, take the oath in Oztroja, Rank 7.",
    steps = [[
A Accept Saintly Invitation from a Windurst gate guard.|MA|windurst,17|Z|240|POS|-230.63,184.05|NPC|Janshura-Rashura|N|Mission 17 is offered by Janshura-Rashura in Port Windurst, Zokima-Rokima in Windurst Walls, Mokyokyo in Windurst Waters, or Rakoh Buuma in Windurst Woods. This guide routes to Janshura-Rashura as the default.|
F Enter Heavens Tower in Windurst Walls.|Z|242|
t Examine the Vestal Chamber door for the Holy Ones' Invitation.|KI|249|Z|242|POS|0,37|N|The door hands over the invitation and the Hero on Behalf of Windurst title. Kupipi, Zubaba and the Sibyl Guards have extra scenes that change nothing.|
F Travel to Balga's Dais.|Z|146|
t Win the Saintly Invitation battlefield.|KI|199|Z|146|N|The win trades the invitation for the Balga Champion Certificate key item and the Victor of the Balga Contest title.|
F Travel to Castle Oztroja.|Z|151|
t Talk to Kaa Toru the Just with a free pack slot.|KI|200|Z|151|POS|-100,145|NPC|Kaa Toru the Just|N|Kaa Toru takes the certificate and hands over the Ashura Necklace plus the Holy Ones' Oath key item. Without a free slot the trade fails and the mission stalls, so clear one first.|
F Enter Heavens Tower.|Z|242|
T Bring the oath to the Vestal Chamber door to complete the mission.|M|windurst,17|KI|200|Z|242|POS|0,37|N|The door takes the oath and the mission completes for Rank 7 and 40,000 gil.|
]],
})
