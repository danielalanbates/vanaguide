# AGENTS.md — vanaguide

Copyright (c) 2026 Daniel Bates / Bates LLC. All rights reserved.
https://batesai.org · help@batesai.org

VanaGuide: the in-game guide addon, its data and generators.
Part of one project with the launcher. **Read [FFXI-on-Mac/AGENTS.md](https://github.com/danielalanbates/FFXI-on-Mac/blob/master/AGENTS.md)
first**: layout, rules, how to hand work back, and what cannot be done away from the owner's Mac.

## Tests (no game needed)

```bash
luajit tools/test_offline.lua
for t in tools/test_*.lua; do luajit "$t" || break; done
for t in tools/test_*.py;  do python3 "$t" || break; done
for t in tools/test_*.sh;  do zsh "$t" || break; done
```

Quest and mission data are generated from a [LandSandBoat](https://github.com/LandSandBoat/server)
checkout (`tools/gen_quests.py <path>`, `tools/gen_missions.py`). Navigation grids are never
committed. Apply player suggestions with `tools/apply_suggestions.py`
(see `suggested-changes/README.md`).

## Never

- Never test this addon on a hosted server.
- Never create releases or tags, push to the default branch, force-push, or add GitHub Actions.
- Never commit game files, accounts, keys or character data.
- Open a pull request from a `muse/*` or `claude/*` branch and say what you ran.

# Guide content requirements

Guides must provide the answers and actions needed to finish their steps. Include required
puzzle solutions, dialogue choices, item quantities and sources, NPC/map locations, waits,
zoning and turn-in order. Spoilers are allowed. Include dialogue only when selecting the
correct choice is relevant to completing the step; omit unrelated conversations and lore.

Preserve authored `data/quest_solutions.lua` overrides when regenerating script-derived
walkthroughs. Do not label an omitted answer as a complete walkthrough or infer that an
expansion/job is enabled on a server merely because a reference wiki documents it.
Never test addons on hosted servers.
