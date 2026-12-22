# Changelog - Drop Condition Overhaul

Details of each release are in src/README.txt. Builds so far: 0.4.2, 0.4.3, 0.4.5, 0.4.6, 0.4.7, 0.4.8 (development),
1.0.0 (first release), 1.0.1, 1.1.1, 1.2.0, 1.2.1, 1.2.2, 1.2.3, 1.2.4, 1.3.0, 1.3.1, 1.3.2, 1.3.3, 1.3.4.

- 1.2.0:  (presets: Custom, Default GAMMA, Enhanced GAMMA, Bell around the middle, Mostly worn, Mostly good; autofill button; sharpness rescaled; debug tab).
- 1.2.1: performance - the MCM read wrapper (every mod's MCM reads pass through it) no longer creates a substring per call; debug switches cached until MCM settings change; loot debug hooks leave immediately when debug is off.
- 1.2.2:
  - New MCM option Guns > "Weapon parts follow the curve" (on by default): a dropped gun gets its parts built from the rolled condition at once. Before, a gun that reached the player's bag without being shown in an inventory window (picked up from the ground, for example) got parts as if it were 83 %, because "G.A.M.M.A. Guns Have No Condition" raises picked-up guns first. Parts are never rebuilt once they exist.
  - Outfits and helmets already in an NPC's inventory always use the armor curve; the MCM option "Also change outfits already in NPC inventory" is removed. A corpse that comes online again (after a load, or after leaving and coming back) no longer gets its outfit re-rolled by the game's own formula.
  - Fixed: only outfits and helmets get the armor roll while an NPC's cosmetics spawn; other items spawned there (glowsticks from glowstick mods, for example) keep their own condition.
  - Fixed: no `!lcc_curve.roll error` when MCM returns no value for an option.
  - Internal: only one of the mod's own wrappers rolls when another mod's wrapper sits between them.
  - Note: a gun rolled twice at death is GAMMA/engine behavior (the death manager runs again when the corpse's binder first updates and when it is opened); both rolls follow the curve.
- 1.2.3:
  - Armor and helmets already in a Zombied NPC's inventory now use the Zombied armor curve, including when a corpse comes back online.
  - Putting gear into a corpse no longer triggers a debug loot message or suppresses the message when you take it back.
- 1.2.4:
  - Player-deposited outfits and helmets keep their condition through corpse reprocessing and save/load.
  - Both ammo switches apply to loose firearm ammunition at death and on first search. Launcher grenades and magazines use their own spawn rules.
  - Corpse debug reports confirmed pickups, including when you take the same item back again.
  - The gun graph shows the fixed 5% floor. Preset names, Autofill documentation, and EN/RU menu labels reflect the shipped behavior.
- 1.3.0:
  - New MCM tab "Always spawn":
    - "Gun on the corpse if none is left" (off by default): an NPC's gun is noted at death; if it is gone when you first open the body (despawned, taken by another NPC, or more than 5 m away) and the body holds no other gun, the same model is spawned there with a gun-curve condition.
    - "Always drop the armor that matches the model" (off by default), with "Also always drop the helmet" and "Keep rare armor rare" (both on). Replaces the "Always Visual Armor" test mod.
    - "Guess the armor for unknown models" (on): models missing from G.A.M.M.A.'s model-to-armor table get a faction + rank outfit from `configs\items\settings\lcc_outfit_fallback.ltx`.
    - "At least one part on mutant corpses" (on): a mutant whose part rolls all fail gives one part, picked by the parts' own chances.
  - Fixed: a preset string with a non-number piece now falls back to the factory preset instead of shifting values.
- 1.3.1:
  - Fixed: MCM's "Forced English names for addons" option now applies to the mod's name in the MCM list and to the Ammo tab.
- 1.3.2:
  - "Always spawn" > "At least one part on mutant corpses" is now off by default. A value you already saved in MCM is kept.
- 1.3.3:
  - Same as 1.3.2 with Windows line endings restored in one script and the readme.
- 1.3.4:
  - Fixed: with "At least one part on mutant corpses" on, a mutant's loot window could still open empty when a low hunting skill took away the only part (seen most on tushkanos). You now get one part.
  - Fixed: "Gun on the corpse if none is left" could give a second gun if you picked up the NPC's gun and dismantled, sold, gave away or dropped it before opening the body. NPCs who died before the update are not covered.
