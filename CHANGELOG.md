# Changelog - Drop Condition Overhaul

Details of each release are in src/README.txt. Builds so far: 0.4.2, 0.4.3, 0.4.5, 0.4.6, 0.4.7, 0.4.8 (development),
1.0.0 (first release), 1.0.1, 1.1.1, 1.2.0, 1.2.1, 1.2.2, 1.2.3, 1.2.4.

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
