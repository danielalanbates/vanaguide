-- Vanaguide :: guides/sandoria_mission_6_2.lua
-- Source-derived from the local LandSandBoat mission script
-- (scripts/missions/sandoria/6_2_Ranperres_Final_Rest.lua) and data/missions.lua.
--
-- Copyright (c) 2026 Bates LLC. All rights reserved.

local G = require('core.guide')

G.register({
    name = "San d'Oria - Ranperre's Final Rest",
    author = 'Vanaguide',
    levels = '1+',
    desc = "Recover the ancient book in the tomb and carry it home, Rank 7.",
    steps = [[
A Accept Ranperre's Final Rest from a San d'Oria gate guard.|MA|sandoria,17|Z|230|POS|93.42,-57.35|NPC|Ambrotien|N|Mission 17 is offered by Ambrotien or Endracion in Southern San d'Oria and Grilau in Northern San d'Oria. This guide routes to Ambrotien as the default.|
F Travel to Chateau d'Oraguille.|Z|233|
t Examine the Prince Royal's door.|Z|233|POS|-38,73|N|The door scene starts the hunt in King Ranperre's Tomb.|
F Travel to King Ranperre's Tomb.|Z|190|
t Examine the Heavy Stone Door to wake the corrupted trio.|Z|190|POS|-39,20|N|Corrupted Yorgos, Soffeil and Ulbrig appear unclaimed. Defeat all three, then examine the door again and take the scene through; the mission moves to the Tombstone step.|
K Defeat Corrupted Yorgos, Soffeil and Ulbrig.|Z|190|N|All three must fall while the mission stands at this step; the last one down moves it on.|
t Examine the Tombstone for the Ancient San d'Orian Book.|KI|269|Z|190|POS|-73.6,20.1|N|The Tombstone hands over the book and takes the Piece of Paper from Leaute's Last Wishes.|
F Return to San d'Oria.|Z|230|
t Show the book to a gate guard, then zone and come back.|Z|230|POS|93.42,-57.35|NPC|Ambrotien|N|The guard takes the book and requires a zone first; zone out and back in, then talk to the guard again, which sends you to the Chateau. Ambrotien, Endracion and Grilau all work.|
F Travel to Chateau d'Oraguille.|Z|233|
t Examine the Prince Royal's door.|Z|233|POS|-38,73|N|The door scene sends you to Perfaumand.|
t Talk to Perfaumand.|Z|233|NPC|Perfaumand|N|Perfaumand's scene sends you back into the tomb.|
F Return to King Ranperre's Tomb.|Z|190|
t Examine the Heavy Stone Door.|Z|190|POS|-39,20|N|The door scene moves the mission to its close.|
F Return to Chateau d'Oraguille.|Z|233|
t Examine the Prince Royal's door.|Z|233|POS|-38,73|N|The door's scene answers the tomb's questions.|
t Talk to Perfaumand.|Z|233|NPC|Perfaumand|N|Perfaumand has the last word before the turn-in.|
F Return to San d'Oria.|Z|230|
T Report to a gate guard to complete the mission.|M|sandoria,17|Z|230|POS|93.42,-57.35|NPC|Ambrotien|N|Ambrotien, Endracion or Grilau closes the mission for Rank 7.|
]],
})
