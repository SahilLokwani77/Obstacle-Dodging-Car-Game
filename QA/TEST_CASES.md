# Test Cases: Obstacle Dodging Car Game

Results are for the fixed build. "manual" = run by the author in LÖVE, "headless" = `QA/headless_tests.lua`. Cases marked Not run have not been executed.

| ID | Area | Steps | Expected | Result | Linked bug |
|---|---|---|---|---|---|
| TC-OD-01 | Launch | Run the game with LÖVE2D | 800x600 window titled "Obstacle Dodging Car Game"; music and engine sound play | Not run | - |
| TC-OD-02 | Movement | Press Left/Right/Up/Down individually | Car moves in the pressed direction at a steady speed | Pass (headless) | - |
| TC-OD-03 | Bounds | Hold each arrow key until the car reaches an edge | Car stops at the window edge and never leaves the screen | Pass (headless) | - |
| TC-OD-04 | Movement | Hold two arrow keys at once (diagonal) | Car moves diagonally | Not run | - |
| TC-OD-05 | Spawning | Wait without moving and note obstacle spawns | A new obstacle appears about every 1.5 s at a random x-position | Pass (headless) | - |
| TC-OD-06 | Collision | Drive into an obstacle | Lives drop by 1, obstacle disappears, crash sound plays, explosion shows about 0.5 s | Pass (headless) | - |
| TC-OD-07 | Collision accuracy | Let obstacles pass just beside the car sprite, then touch one with the car edge | No collision when visibly apart; collision when visibly touching | Not run | - |
| TC-OD-08 | Game over | Lose all 3 lives | "Game Over" text, music and engine sound stop, score stops increasing | Pass (headless) | - |
| TC-OD-09 | Restart | Press R during play, then press R on the game-over screen | R is ignored during play; game restarts from the game-over screen | Pass (headless) | - |
| TC-OD-10 | Pause | Press P during play, then P again | Movement, spawning and score freeze while paused and continue after resume | Pass (headless) | - |
| TC-OD-11 | Pause audio | Press P and listen | Music and engine sound pause and resume with the game | Pass (manual + headless) | OD-01 |
| TC-OD-12 | Pause edge case | Press P on the game-over screen | No effect on the game-over screen and no audio restarts | Pass (headless) | OD-01 |
| TC-OD-13 | Powerup | Wait about 8 s for a powerup and collect it | "Score x2!" shows for about 5 s and score grows twice as fast | Pass (headless) | - |
| TC-OD-14 | Powerup refresh | Collect a second powerup while the first is active | Multiplier timer resets to 5 s (does not stack) | Not run | - |
| TC-OD-15 | Road vs obstacle speed | Watch an obstacle against a road marking | Obstacle looks fixed on the road | Pass (manual + headless) | OD-02 |
| TC-OD-16 | Randomness | Launch twice and note the first 3 obstacle x-positions each time | Different pattern per launch | Pass (manual) | OD-03 |
| TC-OD-17 | Error handling | Temporarily rename assets/car.png and launch | Clear error message instead of a silent crash (record what happens) | Not run | - |

## Automated coverage (headless, mocked LÖVE API)

`QA/headless_tests.lua` automatically checks the logic behind TC-OD-02 to TC-OD-15 (movement, bounds, spawning, collision, game over, restart, pause, powerups) and OD-01/OD-02. Results are in `QA/HEADLESS_TEST_RESULTS.md`. The manual cases above are still needed for visuals, audio and feel.
