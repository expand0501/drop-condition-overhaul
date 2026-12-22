# Drop Condition Overhaul 1.3.3: full review

- Date: 2026-12-22. Commit `3ce77d3`, no uncommitted work in the mod.
- MO2 profiles: `Claude Test` (active) and `v42 - sss24+3dss 5.06` for the mutant loot wrapper and MCM file; `gamma-main` and
  `gamma-dev2` for the patched GAMMA files (Economy `death_manager`, both `ui_mutant_loot` copies: identical in the two
  branches).
- Read: all 13 scripts, the ltx, the UI xml, the English strings. No game was launched.
- Status: findings 1 and 2 fixed in 1.3.4, offline tests in `tests/unit/always_test.lua`; 3 partly done by those tests (no
  in-game test yet); 4 open.

## Findings

### 1. "At least one part" misses corpses whose only part is taken away again (medium, verified in code and offline) - fixed in 1.3.4
`lcc_always.script`, `finish_loot`: the check is `next(loot_table) == nil`.

- **Trigger:** a mutant rolls exactly one part, then the skill system (`haru_skills.script:292`, `monster_on_loot_init`)
  removes one because the hunting skill is still negative. It lowers `count` to 0 but leaves the entry in the table.
- **Consequence:** the table is not empty, so no part is added. The loot window opens with nothing in it.
- **How often:** the skill starts at -4 and gains 0.25 per Survival level, which gives a 3 % removal chance at level 0
  and none from level 12 on. Species with few parts suffer most: a tushkano has two possible parts, one each.
  Offline run of the real `lcc_always.script` with stubs, 200,000 tushkano corpses, Survival level 0:

  | Option | No parts | Empty window (count 0) |
  |---|---|---|
  | Off | 38.7 % | 1.4 % |
  | On | 0 % | 1.4 % |

- **Fix:** treat the table as empty when no entry has `count > 0`; drop the zero entries before adding the part. With the
  option on this also overrides the skill penalty for that corpse, which matches the option's name.
- **Check:** the same offline run must give 0 % in both columns with the option on.

### 2. "Gun on corpse" can give a second gun when the player took the first one (medium, verified in code) - fixed in 1.3.4
`lcc_always.script`, `gun_still_there` / `check_corpse`. Option off by default; on in Expand's settings.

- **Trigger:** the NPC's gun falls on the ground and the player picks it up without opening the body. Before opening it, the
  player dismantles the gun, drops it more than 5 m away, or gives or sells it to an NPC of the stalker class.
- **Consequence:** the gun counts as "gone" and the body gets another one. Once per corpse.
- **Fix:** when the player takes an item whose id and section match a pending record, close that record. The record sits
  on the corpse, so the link has to be stored on the gun too (a se var with the corpse id, set in `do_record`).
- **Check:** pick up the gun, drop it 10 m away, open the body: no new gun.

### 3. The "Always spawn" features have no recorded test (low, verified)
`docs/history.md` has no entry for 1.3.x, the mod has no `tests/unit`, and a search of the autotest scripts and the `dco`
suite found no scenario for the mutant part option. Finding 1 is the kind of case an offline test catches. Suggested:
`tests/unit` tests for the mutant part and the gun record, run with `tools\lua-test.ps1`.

### 4. Deposit protection may no longer be needed (question, inference)
`lcc_corpse.script` protects armor the player puts into a corpse from a new condition roll. Opening a body the normal way
sets `death_dropped` first (`xr_motivator.script`, `use_callback`), and `decide_items_to_keep` then returns before touching
any item. The protection would matter only if a loot window opens without that call. Not traced for every installed mod, so:
keep it until a test with the protection disabled shows whether a deposited outfit ever changes.

## Checked, no problem found
- **Mutant wrapper with "Momopate's Loot Stabilizer"** (it replaces `loot_mutant` too): the second install wraps it and
  only the outer wrapper acts (offline run above used this nesting).
- **D.O.G.M.A slash skinning and FDDA auto-loot** fill the loot through the same `FillList`, so the option applies there.
- Nested wrappers, error paths and restored bindings in `lcc_hook` and `lcc_ammo`; curve math and preset decoding.
- Per-frame work: none. The `ui_mcm.get` wrapper is a byte check for other mods' reads.
- `tools\mod-check.ps1`: 0 errors, 0 warnings, 16 info.
- Newest log (an autotest run): both hook lines report every patch installed; no error from our scripts.

## Tushkano corpses without parts
The saved MCM value is **on**, and it was on in every settings backup checked from 2026-12-19 to 2026-12-22. The log of the
play session no longer exists (autotest runs replaced it), so the cause in that session is **unknown**. Candidates:

| What was seen | Likely cause |
|---|---|
| Window opens, but it is empty | Finding 1. Real, but only about 1 in 70 tushkano corpses |
| Use key does nothing | Corpse already marked as looted: by an NPC, or by D.O.G.M.A "Slash to skin mutants" (on). A knife swing at the dead body puts the parts straight into the bag, and its parts list message is off |
| "Decayed" message | Body older than 12,000 game seconds (3 h 20 min game time) |
| "Nothing useful" message | Should not happen with the option on; would point to a bug not found here, or the option being off then |

To settle it: turn on Debug > "Write debug lines to the log", note which case it is, and keep the log. `[DCO] mutant ...: all
part rolls failed, added ...` proves the option worked for that corpse.

## Order of work
1. Finding 1 with an offline test. 2. Finding 2 with an offline test. 3. A disabled-protection test for finding 4.

## Not covered
In-game behavior, the Russian strings' wording, the MCM graph on screen, a base GAMMA run.
