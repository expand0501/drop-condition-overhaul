Drop Condition Overhaul 1.3.4

WHAT IT DOES
Replaces the uniform min/max roll of dph's "Configurable loot condition" with a curve you shape in MCM:
guns, and armor + helmets, separately, for each NPC rank plus Zombied. Ammo options are carried over.

INSTALL (Mod Organizer 2)
1. Install this zip as a new mod.
2. DISABLE "152- Configurable loot condition - dph" (this mod keeps the old dph paths working by itself; do not run both).
3. Keep "G.A.M.M.A. Economy" enabled. Its death_manager.script stays the active one; this mod does not replace it.
4. Keep MCM enabled. In game, open MCM > Drop Condition Overhaul. Tabs, in order: Armor, Guns, Ammo, Debug,
   Always spawn.
5. If you use "Always Visual Armor" (an earlier test mod), disable it: the Always spawn tab does the same and more.

HOW TO USE
- Each rank has a graph with 4 sliders: minimum %, maximum %, peak position (% of the range), and peak sharpness.
  Sharpness 0 gives a flat roll across the selected range. The graph shows the resulting distribution on a 1-100% axis.
- Preset fills all sliders on the page. Autofill sets Trainee through Master once. Those sliders remain editable.
- Armor: outfits and helmets an NPC already carries (also ones looted from other NPCs) use the curves too.
  Outfits and helmets you put into a corpse keep their condition there, including after save/load.
- Guns keep dph's 5% floor. The graph shows any rolls below the floor collected at 5%.
- Ammo: Amount and Replace old ammo affect loose firearm rounds generated at death and on first search.
  Launcher grenades and magazine contents follow their own rules.

IF SOMETHING BREAKS
Send the lines containing "lcc" from the game log (appdata/logs/xray_*.log) and say what you saw.

LANGUAGES
English (eng) and Russian (rus) strings are both included; the game picks the one matching its language setting.

IF THE MENU LOOKS WRONG
Send the lines containing "lcc" from your log (appdata/logs), and say whether dph is really disabled.

PRESETS
The Preset dropdown has six slots: Custom preset, dph defaults, Peaked dph ranges, Bell around the middle,
Mostly worn, Mostly good. Picking one fills all sliders of the page. Change the sliders, then press
"Save current values into the selected preset" (and Accept) to overwrite that slot. Custom preset is the
safe slot for your own experiments. MCM's Default button restores every slot and every slider.
The two dph presets use dph's per-rank min/max. The other three keep one wide min/max for every rank
(Zombied is lower) and move the peak up with the rank, so higher ranks drop better gear. Typical drops:
- Bell around the middle (5-95%):  Novice 30%, Trainee 36%, Experienced 41%, Professional 47%, Veteran 53%,
                                   Expert 59%, Master 64%, Legend 70%. Zombied 25% (5-70%).
- Mostly worn (5-80%):             Novice 25% ... Legend 45%. Zombied 20% (5-50%).
- Mostly good (10-100%):           Novice 65% ... Legend 85%. Zombied 55% (10-80%).
Slots you edited and saved yourself are never touched; only slots still holding an old factory version (1.0.x, 1.1.0 or 1.1.1) are updated.

AUTOFILL BUTTON
"Autofill values between Novice and Legend" fills Trainee..Master once, from the current Novice and Legend values
(inside whatever preset you have loaded). Adjust the sliders afterwards as you like. Zombied is not touched.

MIN / MAX
If you drag minimum above maximum, maximum follows (and the other way round), so min never exceeds max.

SHARPNESS
At sharpness 100 about 95% of drops now fall within roughly 10% of the condition range (e.g. 1-100 -> about 46-55).
Values up to about 50 look like before.

ALWAYS SPAWN (MCM > Drop Condition Overhaul > Always spawn)
- "Gun on the corpse if none is left" (OFF by default): an NPC's gun is noted at death. When you first open the
  body, and it holds no gun while the noted one is gone (despawned, taken by another NPC, or lying more than 5 m
  away), the same gun model is spawned on the body with a condition from the gun curve. Story and trader NPCs
  who drop nothing on purpose are skipped. A gun you picked up yourself is not replaced, whatever you did with
  it. Only NPCs who die while the option is on are covered.
- "Always drop the armor that matches the model" (OFF by default): skips G.A.M.M.A.'s drop chance for the outfit
  and helmet that belong to the NPC's model. Sub-options: helmets too (ON), keep Nosorog armor and the Spartan
  helmet on G.A.M.M.A.'s normal rules (ON).
- "Guess the armor for unknown models" (ON): NPC models from model packs that are missing in G.A.M.M.A.'s
  model-to-armor table get a typical outfit for their faction and rank (list: configs\items\settings\
  lcc_outfit_fallback.ltx). No separate patch per model pack is needed.
- "At least one part on mutant corpses" (OFF): when every part roll fails, or your low hunting skill takes the only
  part away, you still get one part, picked by the parts' normal chances. Rotten corpses, the
  knife requirement and NPC looting are unchanged.

DEBUG (MCM > Drop Condition Overhaul > Debug)
Both options are OFF by default and only meant for testing.
- "Write debug lines to the log": "[DCO]" lines for gun rolls, spawned outfits and helmets, and successful
  pickups of guns, armor and helmets through the corpse inventory.
- "Show PDA message when looting a corpse": name, rank, and the gun, armor or helmet you just took, with condition.

NOTES
- The mod keeps the Economy death_manager's old dph_loot_cond/weapon|outfit paths answered with dph's defaults,
  so no other mod needs changes.
- Gun parts: the game spreads part conditions around the gun's overall condition, so a low roll gives worn parts.
  "Guns Have No Condition" only changes the displayed overall condition on pickup.
