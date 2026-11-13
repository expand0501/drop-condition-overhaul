# Changelog - Drop Condition Overhaul

Details of each release are in src/README.txt. Builds so far: 0.4.2, 0.4.3, 0.4.5, 0.4.6, 0.4.7, 0.4.8 (development),
1.0.0 (first release), 1.0.1, 1.1.1, 1.2.0, 1.2.1.

- 1.2.0:  (presets: Custom, Default GAMMA, Enhanced GAMMA, Bell around the middle, Mostly worn, Mostly good; autofill button; sharpness rescaled; debug tab).
- 1.2.1: performance - the MCM read wrapper (every mod's MCM reads pass through it) no longer creates a substring per call; debug switches cached until MCM settings change; loot debug hooks leave immediately when debug is off.
