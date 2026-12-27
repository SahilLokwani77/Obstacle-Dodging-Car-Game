# Changelog

## 2026-12-27: QA pass

### Fixed
- **OD-01** Pausing now also pauses the music and engine sound, and P is ignored on the game-over screen so audio does not restart there.
- **OD-02** Obstacles and powerups now scroll at the same speed as the road (`BG_SCROLL_SPEED = 180`) instead of drifting backwards on it. The game is slightly harder as a result.
- **OD-03** The random generator is seeded at startup (`math.randomseed(os.time())`) so obstacle patterns differ between runs.

### Verification
- OD-01 to OD-03 tested manually in LÖVE; OD-01 and OD-02 also by the headless tests.

### Documentation
- **OD-04** README: correct clone URL, removed the broken screenshot reference, added run and test instructions.

### Added
- `QA/` folder with manual test cases, a bug log and headless logic tests (17 checks; 15 pass and 2 fail on the old code, 17 pass after the fixes).

### Not changed
- **OD-05** `powerup_shield.wav` is loaded but no shield powerup exists yet.
