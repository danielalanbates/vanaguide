-- Vanaguide :: guides/bastok_mission_2_3.lua
-- Source-derived from the local LandSandBoat mission scripts
-- (scripts/missions/bastok/2_3_0_The_Emissary.lua and the Sandoria and Windurst
-- part 1 and 2 legs) and data/missions.lua.
--
-- Copyright (c) 2026 Bates LLC. All rights reserved.

local G = require('core.guide')

G.register({
    name = "Bastok - The Emissary",
    author = 'Vanaguide',
    levels = '1+',
    desc = "Carry Bastok's letters to both consuls and return a Rank 3 citizen.",
    steps = [[
A Accept The Emissary from a Bastok gate guard.|MA|bastok,5|Z|235|POS|-361.9,-169.13|NPC|Cleades|N|Mission 5 is offered by Cleades in Bastok Markets, Rashid in Bastok Mines, Malduc in Metalworks, or Argus in Port Bastok. This guide routes to Cleades as the default.|
F Travel to the Metalworks.|Z|237|
t Talk to Naji and take the letter.|KI|6|Z|237|POS|66.9,-4.6|NPC|Naji|N|Naji hands over the Letter to the Consuls (Bastok). Then pick an order: the San d'Oria embassy first or the Windurst embassy first. Do one full embassy, then the other embassy's second run below.|
F Travel to Northern San d'Oria for the San d'Oria embassy first.|Z|231|N|Skip these four steps if you run Windurst first; you will come back for the San d'Oria second run instead.|
t Talk to Baraka to start the San d'Oria leg.|Z|231|POS|36,-2|NPC|Baraka|N|Baraka sends you to Helaku.|
t Talk to Helaku.|Z|231|POS|49,-12|NPC|Helaku|N|Helaku sends you to the prince's secretary in the Chateau.|
F Travel to Chateau d'Oraguille.|Z|233|
t Talk to Halver for the prince's answer.|Z|233|POS|2,0|NPC|Halver|N|Halver's scene plays; with Trust quests on he also hands over his alter-ego cipher.|
F Travel to Ghelsba Outpost.|Z|140|
K Defeat Warchief Vatgit.|Z|140|N|Warchief Vatgit falls to a normal party; no key item is needed for this leg's fight.|
F Return to Northern San d'Oria.|Z|231|
t Report to Helaku to close the San d'Oria leg.|Z|231|POS|49,-12|NPC|Helaku|N|Helaku's scene sends you back to The Emissary with this embassy done.|
F Travel to Port Windurst for the Windurst embassy first.|Z|240|N|Skip these six steps if you run San d'Oria first; you will come back for the Windurst second run instead.|
t Talk to Melek to start the Windurst leg.|Z|240|POS|-80.6,157.3|NPC|Melek|N|Melek points you at Heavens Tower.|
F Enter Heavens Tower in Windurst Walls.|Z|242|N|The cutscene plays on entry.|
t Talk to Kupipi for the Sword Offering.|KI|31|Z|242|POS|2,30|NPC|Kupipi|N|Kupipi hands over the Sword Offering key item, plus Semih's cipher while Trust quests are on.|
F Return to Port Windurst.|Z|240|
t Talk to Gold Skull to swap the sword.|KI|33|Z|240|NPC|Gold Skull|N|The jewelled trader takes the Sword Offering and hands back a Dull Sword. No trade window: talk with the offering held.|
F Travel to Giddeus.|Z|145|
t Talk to Uu Zhoumo.|Z|145|POS|-179,155|NPC|Uu Zhoumo|N|Uu Zhoumo rejects the sword and demands an Aspir Knife instead.|
K Defeat Eyy Mon the Ironbreaker for an Aspir Knife.|Z|145|N|The level 16 Yagudo notorious monster in Giddeus always drops the knife. It is exclusive but trades to the Yagudo normally.|
U Trade the Aspir Knife to Uu Zhoumo.|Z|145|POS|-179,155|NPC|Uu Zhoumo|N|Uu Zhoumo takes the knife; the leg moves to its close.|
F Return to Port Windurst.|Z|240|
t Report to Melek to close the Windurst leg.|Z|240|POS|-80.6,157.3|NPC|Melek|N|Melek's scene sends you back to The Emissary with this embassy done.|
F Travel to Northern San d'Oria for the San d'Oria second run.|Z|231|N|Only if you ran Windurst first. If you ran San d'Oria first, skip to the Windurst second run below.|
t Talk to Helaku and take the first option.|Z|231|POS|49,-12|NPC|Helaku|N|Helaku takes the consul's letter and the second San d'Oria run begins.|
F Travel to Chateau d'Oraguille.|Z|233|
t Talk to Halver.|Z|233|POS|2,0|NPC|Halver|N|Halver's scene plays again.|
F Travel to Horlais Peak.|Z|139|
t Enter the Burning Circle and win the fight.|KI|13|Z|139|N|Level cap 25, up to 6 players, 15 minutes: defeat the Dread Dragon and the Spotter. The win grants the Kindred Crest; no key item is asked for to enter. Leave Grohm in the Metalworks alone until after the win: taking his dialogue first advances the mission past the point where the win grants the crest, and nothing in the script recovers it.|
F Return to Northern San d'Oria.|Z|231|
t Bring the Kindred Crest to Helaku.|KI|29|Z|231|POS|49,-12|NPC|Helaku|N|Helaku takes the crest and hands over the Kindred Report.|
F Travel to Port Windurst for the Windurst second run.|Z|240|N|Only if you ran San d'Oria first. If you ran Windurst first, you already closed it above.|
t Talk to Melek to start Windurst part 2.|Z|240|POS|-80.6,157.3|NPC|Melek|N|Melek takes the consul's letter and the second Windurst run begins.|
F Enter Heavens Tower.|Z|242|
t Talk to Kupipi for the Dark Key.|KI|34|Z|242|POS|2,30|NPC|Kupipi|N|Kupipi hands over the Dark Key.|
F Travel to Balga's Dais.|Z|146|
t Enter the Burning Circle and win the fight.|KI|13|Z|146|N|Level cap 25, up to 6 players, 15 minutes: defeat the Black Dragon and the Searcher. The win grants the Kindred Crest and uses up the Dark Key.|
F Return to Port Windurst.|Z|240|
t Bring the Kindred Crest to Melek.|KI|29|Z|240|POS|-80.6,157.3|NPC|Melek|N|Melek takes the crest and hands over the Kindred Report. Kupipi in Heavens Tower has an optional scene first; it changes nothing.|
F Return to the Metalworks.|Z|237|
T Report to Naji with the Kindred Report to complete the mission.|M|bastok,5|KI|29|Z|237|POS|66.9,-4.6|NPC|Naji|N|Naji takes the Kindred Report. Reward: 3,000 gil, the Adventurer's Certificate key item, Rank 3, and the title Certified Adventurer.|
]],
})
