-- Headless logic tests for main.lua using a mocked LÖVE API (no window, no audio).
-- Usage:  lua QA/headless_tests.lua "Obstacle Dodging Car Game/main.lua"
-- Covers game logic only (movement, collisions, lives, score, powerups, pause). Rendering and real audio are not tested.

local path = MAIN_PATH or (arg and arg[1]) or "Obstacle Dodging Car Game/main.lua"
local results = {}
local function check(id, desc, cond)
  results[#results + 1] = { id = id, desc = desc, pass = cond and true or false }
end

local function newSource()
  local s = { calls = {} }
  for _, m in ipairs({ "play", "stop", "pause", "setLooping", "setVolume" }) do
    s[m] = function(self) self.calls[m] = (self.calls[m] or 0) + 1 end
  end
  return s
end

local function boot(keys)
  sources = {}
  quit_arg = nil
  local down = keys or {}
  love = {
    window = { setMode = function() end, setTitle = function() end },
    graphics = {
      newImage = function() return { getWidth = function() return 100 end, getHeight = function() return 600 end } end,
      draw = function() end, print = function() end, printf = function() end, setColor = function() end,
    },
    audio = { newSource = function(f) local s = newSource(); sources[f:match("([^/]+)$")] = s; return s end },
    keyboard = { isDown = function(k) return down[k] end },
    event = { quit = function(a) quit_arg = a end },
  }
  math.random = function(a, b) return a end -- deterministic spawns
  dofile(path)
  love.load()
  return down
end

local function step(sec, dt)
  dt = dt or 1 / 60
  for _ = 1, math.floor(sec / dt + 0.5) do love.update(dt) end
end

local function hit(list, item)
  item.x, item.y = car.x, car.y
  item.width = item.width or 40; item.height = item.height or 30; item.speed = 0
  table.insert(list, item)
  love.update(1 / 60)
end

-- T01 car stays inside the window after the first update
boot(); love.update(1 / 60)
check("T01", "Car is inside the window after the first update", car.y + car.height <= WINDOW_HEIGHT and car.x >= 0)

-- T02 left movement speed and edge clamp
local k = boot({ left = true }); local x0 = car.x; step(0.1)
check("T02a", "Holding Left moves the car about 70 px in 0.1 s", math.abs((x0 - car.x) - 70) < 2)
step(5)
check("T02b", "Car stops at the left edge (x == 0)", car.x == 0)

-- T03 obstacle spawn
boot(); step(1.6)
check("T03", "An obstacle spawns after about 1.5 s", #obstacles >= 1)

-- T04 collision removes obstacle, costs a life, plays crash sound, shows explosion
boot(); hit(obstacles, {})
check("T04", "Collision: lives 3->2, obstacle removed, crash sound played, explosion shown",
  car.lives == 2 and #obstacles == 0 and sources["crash.wav"].calls.play == 1 and explosion ~= nil)

-- T05 game over after three hits
boot(); hit(obstacles, {}); hit(obstacles, {}); hit(obstacles, {})
local s_over = score; step(1)
check("T05a", "Three hits -> gameOver, lives 0", gameOver == true and car.lives == 0)
check("T05b", "Game over stops music and engine sound", sources["bgm.mp3"].calls.stop == 1 and sources["engine_rev.wav"].calls.stop == 1)
check("T05c", "Score stops increasing after game over", score == s_over)

-- T06/T07 score multiplier
boot(); step(1)
local base = score; step(1); local rate1 = score - base
hit(powerups, { width = 16, height = 16 })
check("T06a", "Powerup pickup activates the multiplier and plays pickup sound", multiplierActive == true and sources["pickup.wav"].calls.play == 1)
local b2 = score; step(1); local rate2 = score - b2
check("T06b", "Score grows about twice as fast while multiplier is active", math.abs(rate2 / rate1 - 2) < 0.1)
step(5.2)
check("T07", "Multiplier expires after about 5 s", multiplierActive == false)

-- T08 pause freezes the game
boot(); love.keypressed("p"); local s0 = score; step(1)
check("T08", "Pause freezes score and movement", gamePaused == true and score == s0)

-- T09 pause audio (OD-01)
boot(); love.keypressed("p")
check("T09", "Pause also pauses music and engine sound (OD-01)", (sources["bgm.mp3"].calls.pause or 0) >= 1 and (sources["engine_rev.wav"].calls.pause or 0) >= 1)

-- T10 pressing P on the game-over screen must not restart audio
boot(); hit(obstacles, {}); hit(obstacles, {}); hit(obstacles, {}); love.keypressed("p")
check("T10", "P on the game-over screen does not restart music", sources["bgm.mp3"].calls.play == 1)

-- T11 road scroll vs obstacle speed (OD-02)
boot(); step(0.5); local scroll = bgY / 0.5; step(1.2)
check("T11", "Obstacle speed >= road scroll speed (OD-02)", obstacles[1] and obstacles[1].speed >= scroll)

-- T12 restart key
boot(); love.keypressed("r")
check("T12a", "R is ignored while playing", quit_arg == nil)
hit(obstacles, {}); hit(obstacles, {}); hit(obstacles, {}); love.keypressed("r")
check("T12b", "R on the game-over screen restarts the game", quit_arg == "restart")

local failed = 0
for _, r in ipairs(results) do
  if not r.pass then failed = failed + 1 end
  print(string.format("%s  %-5s %s", r.pass and "PASS" or "FAIL", r.id, r.desc))
end
print(string.format("\n%d passed, %d failed (%d checks)", #results - failed, failed, #results))
if not rawget(_G, "MAIN_PATH") then os.exit(failed == 0 and 0 or 1) end
