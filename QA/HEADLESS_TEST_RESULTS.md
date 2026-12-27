# Headless test results (mocked LÖVE API)

`QA/headless_tests.lua` loads `main.lua` with a fake `love` table (no window, no real audio) and checks the game logic.
It covers movement, bounds, spawning, collisions, lives, game over, score multiplier, pause and restart.
It does **not** cover rendering, real audio output or how the game feels. Those stay manual (see TEST_CASES.md).

Run it yourself (needs plain Lua or LuaJIT installed):

```
lua QA/headless_tests.lua "Obstacle Dodging Car Game/main.lua"
```

## Original main.lua

```
PASS  T01   Car is inside the window after the first update
PASS  T02a  Holding Left moves the car about 70 px in 0.1 s
PASS  T02b  Car stops at the left edge (x == 0)
PASS  T03   An obstacle spawns after about 1.5 s
PASS  T04   Collision: lives 3->2, obstacle removed, crash sound played, explosion shown
PASS  T05a  Three hits -> gameOver, lives 0
PASS  T05b  Game over stops music and engine sound
PASS  T05c  Score stops increasing after game over
PASS  T06a  Powerup pickup activates the multiplier and plays pickup sound
PASS  T06b  Score grows about twice as fast while multiplier is active
PASS  T07   Multiplier expires after about 5 s
PASS  T08   Pause freezes score and movement
FAIL  T09   Pause also pauses music and engine sound (OD-01)
PASS  T10   P on the game-over screen does not restart music
FAIL  T11   Obstacle speed >= road scroll speed (OD-02)
PASS  T12a  R is ignored while playing
PASS  T12b  R on the game-over screen restarts the game

15 passed, 2 failed (17 checks)
```

## Fixed main.lua (fixes/main.lua)

```
PASS  T01   Car is inside the window after the first update
PASS  T02a  Holding Left moves the car about 70 px in 0.1 s
PASS  T02b  Car stops at the left edge (x == 0)
PASS  T03   An obstacle spawns after about 1.5 s
PASS  T04   Collision: lives 3->2, obstacle removed, crash sound played, explosion shown
PASS  T05a  Three hits -> gameOver, lives 0
PASS  T05b  Game over stops music and engine sound
PASS  T05c  Score stops increasing after game over
PASS  T06a  Powerup pickup activates the multiplier and plays pickup sound
PASS  T06b  Score grows about twice as fast while multiplier is active
PASS  T07   Multiplier expires after about 5 s
PASS  T08   Pause freezes score and movement
PASS  T09   Pause also pauses music and engine sound (OD-01)
PASS  T10   P on the game-over screen does not restart music
PASS  T11   Obstacle speed >= road scroll speed (OD-02)
PASS  T12a  R is ignored while playing
PASS  T12b  R on the game-over screen restarts the game

17 passed, 0 failed (17 checks)
```

## Reading the results

- T09 failing on the original confirms OD-01 (pause does not pause audio).
- T11 failing on the original confirms OD-02 (obstacles slower than the road scroll).
- All other checks pass on both versions, so the fixes did not break existing behaviour.
- OD-03 (unseeded random) is probed separately: in LuaJIT 2.1 two fresh runtimes returned the same first values (604, 531, 449).
