# QA Bug Log: Obstacle Dodging Car Game

Found by code review and test planning, then verified by the author (Sahil Lokwani) by running the game in LÖVE; OD-01 and OD-02 are also covered by automated headless tests. Status values: Open, Fixed, Verified, Cannot reproduce.

| ID | Severity | Type | Title | Status |
|---|---|---|---|---|
| OD-01 | Low | bug | Pausing the game does not pause music or engine sound | Verified |
| OD-02 | Low | bug | Obstacles and powerups scroll slower than the road (100 vs 180 px/s) | Verified |
| OD-03 | Low | bug | Possible unseeded random generator: same obstacle pattern on every launch | Verified |
| OD-04 | Low | documentation | README: clone URL contains YOUR_USERNAME placeholder and screenshot link is broken | Fixed |
| OD-05 | Info | enhancement | Unused shield sound asset and loader code | Open (info) |

## OD-01: Pausing the game does not pause music or engine sound

- **Severity:** Low
- **Type:** bug
- **Status:** Verified
- **Verification:** Headless test T09 (fails on the old code, passes after the fix) and a manual run in LÖVE.
- **Found by:** Code review: `love.keypressed` only toggles `gamePaused`; `bgm` and `engineRevSound` are never paused.

**Steps to reproduce**

1. Launch the game.
2. Press P to pause.
3. Listen to the audio.

**Expected:** Music and engine loop pause together with the game and resume on the second P.

**Actual:** Confirmed by headless test T09: on the original main.lua the pause key never calls pause() on the music or engine sources (FAIL); on the fixed file it does (PASS). Still confirm by ear in LÖVE.

**Proposed fix:** Pause/resume both audio sources when toggling pause; ignore P on the game-over screen so audio is not restarted there.

## OD-02: Obstacles and powerups scroll slower than the road (100 vs 180 px/s)

- **Severity:** Low
- **Type:** bug
- **Status:** Verified
- **Verification:** Headless test T11 (fails on the old code, passes after the fix) and a manual run in LÖVE.
- **Found by:** Code review: background scrolls at 180 px/s (`bgY + 180 * dt`) but obstacles and powerups use `speed = 100`.

**Steps to reproduce**

1. Start the game.
2. Watch an obstacle next to a road marking or background detail.

**Expected:** Obstacles stay fixed relative to the road.

**Actual:** Confirmed by headless test T11: obstacle speed 100 is below road scroll speed 180 on the original (FAIL); the fixed file passes. The visual effect still needs to be confirmed in LÖVE.

**Proposed fix:** Use one shared constant `BG_SCROLL_SPEED` for road, obstacles and powerups. Note: obstacles become faster, so the game gets slightly harder.

## OD-03: Possible unseeded random generator: same obstacle pattern on every launch

- **Severity:** Low
- **Type:** bug
- **Status:** Verified
- **Verification:** Manual run in LÖVE; a LuaJIT probe also showed the same unseeded sequence.
- **Found by:** Code review: `math.random` is used for spawn positions and `math.randomseed` is never called.

**Steps to reproduce**

1. Launch the game and note the x-position of the first 3 obstacles.
2. Close and relaunch.
3. Compare.

**Expected:** A different obstacle pattern on each launch.

**Actual:** Probe: in LuaJIT 2.1 (the runtime LÖVE uses) unseeded math.random(0,760) returned the identical sequence 604, 531, 449 in two fresh runtimes. Likely a real bug, but LÖVE may seed internally: launch the game twice in LÖVE and compare the first obstacles. If they differ, mark "Cannot reproduce" and do not count it.

**Proposed fix:** Call `math.randomseed(os.time())` in `love.load`.

## OD-04: README: clone URL contains YOUR_USERNAME placeholder and screenshot link is broken

- **Severity:** Low
- **Type:** documentation
- **Status:** Fixed
- **Verification:** README reviewed after the edit.
- **Found by:** Review of README.md: line with `git clone https://github.com/YOUR_USERNAME/...`; image `assets/screenshot.png` does not exist in the repository.

**Steps to reproduce**

1. Open the repository README on GitHub.
2. Check the clone command and the Screenshot section.

**Expected:** Working clone command and a visible gameplay screenshot.

**Actual:** Placeholder username and a broken image.

**Proposed fix:** Replace with `SahilLokwani77`, upload a gameplay screenshot/GIF and update the path. (Manual edit, not in the patch.)

## OD-05: Unused shield sound asset and loader code

- **Severity:** Info
- **Type:** enhancement
- **Status:** Open (info)
- **Found by:** Code review: `powerupShieldSound` is loaded and its volume set, but never played; no shield powerup exists.

**Steps to reproduce**

1. Search main.lua for `powerupShieldSound`.

**Expected:** No dead code or assets.

**Actual:** Loaded but unused.

**Proposed fix:** Remove the dead code or implement a shield powerup. (Not in the patch.)

## Enhancements (not counted as bugs)

- Difficulty scaling over time (faster obstacles, shorter spawn interval)
- Persist a high score to disk
- Add a `.love` release build to GitHub Releases for one-click play
