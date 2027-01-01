-- Vanaguide :: guides/init.lua
-- Every guide that ships with the addon.  Guides are plain Lua files that call
-- G.register{...}; adding one means dropping it in this folder and naming it here.
--
-- Copyright (c) 2026 Bates LLC.  All rights reserved.

require('guides.starting_out')
require('guides.subjob')
require('guides.squire_intro')
require('guides.squire_trial')
require('guides.knight_trial')
require('guides.sandoria_mission_1_1')
require('guides.sandoria_mission_1_2')
require('guides.sandoria_mission_1_3')
require('guides.sandoria_mission_2_1')
require('guides.bastok_mission_1_1')
require('guides.bastok_mission_1_2')
require('guides.bastok_mission_1_3')
require('guides.windurst_mission_1_1')
require('guides.windurst_mission_1_2')

-- Every quest the server implements, one guide per area, built from data/quests.lua.
require('guides.generated')

-- The HorizonXI solo EXP and gil route.  After the generated guides so the numbers
-- docs/GUIDE_AUDIT.md uses for them stay the same.
require('guides.solo_horizon')

-- One guide per RetroAchievements set, from data/achievements.lua.  Last on purpose: guides
-- are numbered in registration order, and saved progress and the audit tools key on those
-- numbers, so new guides only ever go on the end.
require('guides.achievements')

-- Rank-up mission sequels, newest last so every guide above keeps its number.
require('guides.bastok_mission_2_1')
require('guides.windurst_mission_1_3')
require('guides.bastok_mission_2_2')
require('guides.sandoria_mission_2_2')
require('guides.windurst_mission_2_1')
require('guides.bastok_mission_2_3')
require('guides.sandoria_mission_2_3')
require('guides.windurst_mission_2_2')
require('guides.bastok_mission_3_1')
require('guides.sandoria_mission_3_1')
require('guides.windurst_mission_3_1')
require('guides.bastok_mission_3_2')
require('guides.sandoria_mission_3_2')
require('guides.windurst_mission_3_2')
require('guides.bastok_mission_3_3')
require('guides.sandoria_mission_3_3')
require('guides.windurst_mission_3_3')
require('guides.bastok_mission_4_1')
require('guides.sandoria_mission_4_1')
require('guides.windurst_mission_4_1')
require('guides.bastok_mission_5_1')
require('guides.sandoria_mission_5_1')
require('guides.windurst_mission_5_1')
require('guides.bastok_mission_5_2')
require('guides.sandoria_mission_5_2')
require('guides.windurst_mission_5_2')
require('guides.bastok_mission_6_1')
require('guides.sandoria_mission_6_1')
require('guides.windurst_mission_6_1')
require('guides.bastok_mission_6_2')
require('guides.sandoria_mission_6_2')
require('guides.windurst_mission_6_2')
require('guides.bastok_mission_7_1')
require('guides.sandoria_mission_7_1')
require('guides.windurst_mission_7_1')

return true
