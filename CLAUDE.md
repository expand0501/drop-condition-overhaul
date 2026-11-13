# Drop Condition Overhaul

Replaces "152- Configurable loot condition - dph": condition of guns, armor and helmets on dead NPCs is rolled from
a single-peak curve configured per rank in MCM instead of a uniform min/max roll. Released as 1.0.0, now 1.2.0.
Shipped readme: `src/README.txt` (install, presets, sliders, debug options).

## Files
- `src/gamedata/scripts/lcc_curve.script`: curve math, `VERSION` constant.
- `src/gamedata/scripts/lcc_hook.script`: hooks into loot generation.
- `src/gamedata/scripts/lcc_ui.script` + `src/gamedata/configs/ui/ui_lcc.xml` + `src/gamedata/textures/ui/lcc_px.dds`:
  live graph inside MCM.
- `src/gamedata/scripts/lcc_1_armor_mcm.script` … `lcc_4_debug_mcm.script`: MCM tabs Armor, Guns, Ammo, Debug.
- `src/gamedata/scripts/lcc_debug.script`: `[DCO]` log lines / PDA messages (debug options, off by default).
- `src/gamedata/configs/text/{eng,rus}/ui_st_lcc.xml`: strings (rus = Windows-1251).

## Version
Appears in: `mod.json`, `src/README.txt` title, `VERSION` in `lcc_curve.script`.

## Decisions (keep)
- Ranks Novice … Legend plus Zombied as its own entry; guns and armor configured separately, helmets follow armor.
- 4 sliders per curve: min, max, peak position, peak sharpness; graph (≈50 bars) above each rank's sliders,
  live while dragging. MCM preset dropdown (6 slots), interpolation between Novice and Legend, autofill button.
- dph's ammo options carried over (ammo amount multiplier, no old ammo).
- Keeps answering the old `dph_loot_cond/...` MCM paths, because "G.A.M.M.A. Economy"'s `death_manager.script`
  overrides dph's and must stay enabled. dph's mod is disabled, not deleted.
- Outfits already in an NPC's inventory (possibly looted from other NPCs) keep the game's roll by default.
- Stashes are out of scope.
- 5–95 % min/max with sharpness 15 is the intended spread (confirmed in Expand's v30 MO2 profile).

## Check in game
Enable MCM > Drop Condition Overhaul > Debug > "Write debug lines to the log" and search the log for `[DCO]`.
