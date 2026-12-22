# Drop Condition Overhaul

Replaces "152- Configurable loot condition - dph": condition of guns, armor and helmets on dead NPCs is rolled from
a single-peak curve configured per rank in MCM instead of a uniform min/max roll. First release 1.0.0. Current version 1.3.4.
Shipped readme: `src/README.txt` (install, presets, sliders, debug options).

## Files
- `src/gamedata/scripts/lcc_curve.script`: curve math, `VERSION` constant.
- `src/gamedata/scripts/lcc_hook.script`: hooks into loot generation.
- `src/gamedata/scripts/lcc_ammo.script`: applies the ammo settings during both Economy loot passes.
- `src/gamedata/scripts/lcc_corpse.script`: confirms corpse transfers and protects deposited armor and helmets.
- `src/gamedata/scripts/lcc_ui.script` + `src/gamedata/configs/ui/ui_lcc.xml` + `src/gamedata/textures/ui/lcc_px.dds`:
  live graph inside MCM.
- `src/gamedata/scripts/lcc_always.script` + `src/gamedata/configs/items/settings/lcc_outfit_fallback.ltx`: "Always spawn"
  (gun on corpse, always-drop armor, faction + rank outfit for unknown NPC models, at least one mutant part).
- `src/gamedata/scripts/lcc_1_armor_mcm.script` … `lcc_5_always_mcm.script`: MCM tabs Armor, Guns, Ammo, Debug, Always spawn.
- `src/gamedata/scripts/lcc_debug.script`: `[DCO]` log lines / PDA messages (debug options, off by default).
- `src/gamedata/configs/text/{eng,rus}/ui_st_lcc.xml`: strings (rus = Windows-1251).

## Version
Appears in: `mod.json`, `src/README.txt` title, `VERSION` in `lcc_curve.script`.

## Decisions (keep)
- Ranks Novice … Legend plus Zombied as its own entry; guns and armor configured separately, helmets follow armor.
- 4 sliders per curve: min, max, peak position, peak sharpness. The graph shows the sampled distribution, including
  the fixed 5% floor for guns. MCM has six preset slots and a one-time Novice-to-Legend autofill button.
- The two ammo options affect loose firearm ammo generated at death and on first search. Magazines and launcher
  grenades follow their own generation rules.
- MCM is required.
- Every left-tree (menu) name uses a `ui_mcm_menu_*` id: MCM's "Forced English names" option only affects those.
- Keeps answering the old `dph_loot_cond/...` MCM paths, because "G.A.M.M.A. Economy"'s `death_manager.script`
  overrides dph's and must stay enabled. dph's mod is disabled, not deleted.
- Outfits already in an NPC's inventory (possibly looted from other NPCs) always use the armor curve (Expand, 2026-11-26;
  1.2.1 had an MCM option, off by default, removed: corpses coming online again re-roll their own outfit that way).
  A confirmed player deposit is protected for that item and corpse until ownership changes.
- Stashes are out of scope.
- Always spawn (1.3.0, Expand 2026-12-09): gun on corpse OFF by default (noted at death, checked once on the player's
  first `npc_on_use`; spawns only if the corpse has no firearm and the noted gun is despawned, held by another NPC or
  more than 5 m away; a gun the player picked up closes the record for good; skipped for `dont_keep_items` NPCs). Always-drop armor OFF, helmets ON, keep rare ON (rare =
  Economy's own `validate_drop`), unknown-model fallback ON (outfit only), mutant part OFF since 1.3.2 (player loot window only; also when a callback lowered the only part's count to 0;
  the part list is read from the loot script's own `utils_data.collect_section` call, no re-roll, so no extra
  `monster_on_loot_init` events). Replaces the AlwaysVisualArmor 0.1.1 test mod.
- 5–95 % min/max with sharpness 15 is the intended spread (confirmed in Expand's v30 MO2 profile).

## Check in game
Enable MCM > Drop Condition Overhaul > Debug > "Write debug lines to the log" and search the log for `[DCO]`.

## More detail (read only the section the task needs)
- `docs/history.md` (versions, build progress, test runs, regression plans): "1.2.4 regression checks"; "1.2.3 regression checks"; "In-game test 2026-11-26 (1.2.1, profile `Claude Test`, `tools\autotest\run.ps1 -Suite dco`)"
