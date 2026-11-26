# Drop Condition Overhaul

Replaces "152- Configurable loot condition - dph": condition of guns, armor and helmets on dead NPCs is rolled from
a single-peak curve configured per rank in MCM instead of a uniform min/max roll. Released as 1.0.0, now 1.2.2 (released 2026-11-26).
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
- Outfits already in an NPC's inventory (possibly looted from other NPCs) always use the armor curve (Expand, 2026-11-26;
  1.2.1 had an MCM option, off by default, removed: corpses coming online again re-roll their own outfit that way).
- Stashes are out of scope.
- 5–95 % min/max with sharpness 15 is the intended spread (confirmed in Expand's v30 MO2 profile).

## Check in game
Enable MCM > Drop Condition Overhaul > Debug > "Write debug lines to the log" and search the log for `[DCO]`.

## In-game test 2026-11-26 (1.2.1, profile `Claude Test`, `tools\autotest\run.ps1 -Suite dco`)
Passed: curves per rank and Zombied on real corpses, dph defaults, 5 % gun floor, inventory outfits on/off, no MCM values,
MCM window open/close, debug log/PDA, Outfit Drop Chance wrapper order. Findings:
- Save + load re-rolls items on an unlooted corpse: default GAMMA behavior (Expand), not ours.
- Fixed in source (not released yet): `lcc_curve.effective` used `tonumber(get(...))`, which errors when `ui_mcm.get` returns no value.
- Guns rolled twice (verified by caller trace 2026-11-26): the engine's `xr_motivator.script` (modded exes) calls
  `death_manager.decide_items_to_keep(object)` on a dead NPC's first binder update (right after death and every time the
  corpse comes online after a load) without an id, so `death_dropped` never stops it; opening the corpse
  (`create_release_item`) runs it again. Each run re-rolls guns through Economy's `keep_item`. GAMMA/engine behavior
  (also the save/load re-roll), not ours; both rolls follow the curve. Also seen: the active gun visited twice in one
  pass (inference: `134- Weapons Drop on bodies` moves it with `transfer_item` during the inventory loop).
  The call-depth guards added in `lcc_hook` were for a wrong theory (wrapper stacking); kept as protection.
- Armor after a corpse comes online again (verified in game 2026-11-26): the engine's re-run of `decide_items_to_keep`
  treats the corpse's outfit/helmet (spawned by `spawn_cosmetics`, now in its inventory) as an inventory outfit. With
  "Also change outfits already in NPC inventory" off (default) it gets the game's roll (e.g. 40 % -> 20 %), with it on
  our curve. Same mechanism as the save/load re-roll. Fixed in source: always the curve now, MCM option removed (Expand).
- Gun parts build once (verified in game, run `autotest-20261126-130727`): parts unchanged after the death manager ran again.
- Fixed in source: `spawn_with_condition` during `spawn_cosmetics` gave the armor roll to every item spawned there,
  e.g. glowstick mods' glowsticks (`device_glowstick_blue -> 71%` in the log). Now only outfits/helmets (class
  EQU_STLK / E_STLK / E_HLMET / EQU_HLMT).
- Parts (verified in code and game 2026-11-26): the mod sets only the overall condition. GAMMA builds parts from it the
  first time `item_parts.get_parts_con(obj, nil, true)` runs for the item (weapons are never re-evaluated after that).
  That call comes from the part dots under every item icon (`z_item_icon_info.script`, dots on in GAMMA's MCM values)
  as soon as an inventory/loot window shows the item, and from the hover tooltip. So in normal corpse looting 1.2.1
  already gave parts from our roll. Only a gun that reaches the player's bag without being shown (picked up from the
  ground, maybe the Autolooter, dots off) got parts from 83 % ("Guns Have No Condition" raises it first on pickup).
  Armor: parts always from our roll (nothing raises armor).
  Fixed in source: after the gun roll, `lcc_hook` builds the parts (`item_parts.evaluate_parts`) when the gun has none
  yet (never rebuilds: the death manager re-runs on every corpse respawn), MCM Guns > "Weapon parts follow the curve" (`build_parts`, default on). Verified in game with test
  copies: parts from the roll with the option on, from 83 % with it off (run `autotest-20261126-122807` in `reports`).
