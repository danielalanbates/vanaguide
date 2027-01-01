-- Vanaguide :: guides/sandoria_mission_2_3.lua
-- Source-derived from the local LandSandBoat mission scripts
-- (scripts/missions/sandoria/2_3_0_Journey_Abroad.lua and the Journey to Bastok
-- and Journey to Windurst part 1 and 2 legs) and data/missions.lua.
--
-- Copyright (c) 2026 Bates LLC. All rights reserved.

local G = require('core.guide')

G.register({
    name = "San d'Oria - Journey Abroad",
    author = 'Vanaguide',
    levels = '1+',
    desc = "Carry San d'Oria's letters to both consuls and return a Rank 3 citizen.",
    steps = [[
A Accept Journey Abroad from a San d'Oria gate guard.|MA|sandoria,5|Z|230|POS|93.42,-57.35|NPC|Ambrotien|N|Mission 5 is offered by Ambrotien or Endracion in Southern San d'Oria and Grilau in Northern San d'Oria. This guide routes to Ambrotien as the default.|
F Travel to Chateau d'Oraguille.|Z|233|
t Talk to Halver and take the letter.|KI|5|Z|233|POS|2,0|NPC|Halver|N|Halver hands over the Letter to the Consuls (San d'Oria), plus his alter-ego cipher while Trust quests are on. Then pick an order: the Bastok embassy first or the Windurst embassy first. Do one full embassy, then the other embassy's second run below.|
F Travel to the Metalworks for the Bastok embassy first.|Z|237|N|Skip these four steps if you run Windurst first; you will come back for the Bastok second run instead.|
t Talk to Savae E Paleade to start the Bastok leg.|Z|237|POS|23.7,-43.4|NPC|Savae E Paleade|N|Savae E Paleade takes the consul's letter and the dig begins.|
t Talk to Pius, then Grohm, and clear a pack slot first.|Z|237|POS|99,-12|NPC|Pius|N|Pius sends you to Grohm, who hands over three pickaxes. With a full pack he asks you to come back instead, so free a slot before you talk.|
t Mine one Onz of Mythril Sand.|Z|237|N|The mission script does not say where; Zeruhn Mines pickaxe points are the natural spot. One onz is enough.|
U Trade the Onz of Mythril Sand to Savae E Paleade.|Z|237|POS|23.7,-43.4|NPC|Savae E Paleade|N|Savae E Paleade takes the sand; the Bastok leg is done and the mission moves on.|
F Travel to Windurst Woods for the Windurst embassy first.|Z|241|N|Skip these five steps if you run Bastok first; you will come back for the Windurst second run instead.|
t Talk to Mourices to start the Windurst leg.|Z|241|POS|-50.6,-27.6|NPC|Mourices|N|Mourices takes the consul's letter and points you at Heavens Tower.|
F Enter Heavens Tower in Windurst Walls.|Z|242|N|The cutscene plays on entry.|
t Talk to Kupipi for the Shield Offering.|KI|32|Z|242|POS|2,30|NPC|Kupipi|N|Kupipi hands over the Shield Offering key item, plus Semih's cipher while Trust quests are on.|
F Travel to Giddeus.|Z|145|
t Talk to Uu Zhoumo with the Shield Offering held.|Z|145|POS|-179,155|NPC|Uu Zhoumo|N|Uu Zhoumo takes the offering and names his price: two shields.|
t Obtain exactly two Parana Shields.|Z|145|N|The mission script does not say where; the trade must match exactly two, no more.|
U Trade both Parana Shields to Mourices.|Z|241|POS|-50.6,-27.6|NPC|Mourices|N|Mourices takes the pair; the Windurst leg is done and the mission moves on.|
F Travel to Windurst Woods for the Windurst second run.|Z|241|N|Only if you ran Bastok first. If you ran Windurst first, you already closed it above.|
t Talk to Mourices to start Windurst part 2.|Z|241|POS|-50.6,-27.6|NPC|Mourices|N|Mourices opens the second Windurst run.|
F Enter Heavens Tower.|Z|242|
t Talk to Kupipi for the Dark Key.|KI|34|Z|242|POS|2,30|NPC|Kupipi|N|Kupipi hands over the Dark Key.|
F Travel to Balga's Dais.|Z|146|
t Enter the Burning Circle and win the fight.|KI|13|Z|146|N|Level cap 25, up to 6 players, 15 minutes: defeat the Black Dragon and the Searcher. The win grants the Kindred Crest and uses up the Dark Key. Kupipi in Heavens Tower has an optional scene first; it changes nothing.|
F Return to Windurst Woods.|Z|241|
t Bring the Kindred Crest to Mourices.|KI|29|Z|241|POS|-50.6,-27.6|NPC|Mourices|N|Mourices takes the crest and hands over the Kindred Report.|
F Travel to the Metalworks for the Bastok second run.|Z|237|N|Only if you ran Windurst first. If you ran Bastok first, you already closed it above.|
t Talk to Savae E Paleade to start Bastok part 2.|Z|237|POS|23.7,-43.4|NPC|Savae E Paleade|N|Savae E Paleade opens the second Bastok run.|
t Talk to Pius, then Grohm, in that order.|Z|237|POS|99,-12|NPC|Pius|N|Pius first, then Grohm: his scene moves the mission to the battlefield step, and the order matters.|
F Travel to Waughroon Shrine.|Z|144|
t Enter the Burning Circle and win the fight.|KI|13|Z|144|N|Level cap 25, up to 6 players, 15 minutes: defeat the Dark Dragon and the Seeker. The win grants the Kindred Crest; no key item is asked for anywhere in this leg's script.|
F Return to the Metalworks.|Z|237|
t Bring the Kindred Crest to Savae E Paleade.|KI|29|Z|237|POS|23.7,-43.4|NPC|Savae E Paleade|N|Savae E Paleade takes the crest and hands over the Kindred Report.|
F Return to Chateau d'Oraguille.|Z|233|
T Report to Halver with the Kindred Report to complete the mission.|M|sandoria,5|KI|29|Z|233|POS|2,0|NPC|Halver|N|Halver takes the Kindred Report. Reward: Rank 3, 3,000 gil, the Adventurer's Certificate key item, and the title Certified Adventurer.|
]],
})
