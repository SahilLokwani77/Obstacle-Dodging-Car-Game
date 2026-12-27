# 🚗 Obstacle Dodging Car Game 🎮

A 2D car dodging game built using **Lua** and the **LÖVE2D** framework.  
Control your car, avoid obstacles, collect powerups, and survive as long as possible!

---

## 🔥 Features

- ⏱️ Real-time Score System
- 💥 Explosions & Collision Detection
- ⭐ Score Multiplier Powerups
- 🎵 Sound Effects & Background Music
- 🎮 Keyboard Controls
- ⏸️ Pause / Restart Support
- 🖼️ Scrolling Background Effect
- 💻 Works on Desktop (Windows/Linux/Mac)

---

## 🕹️ Controls

| Key       | Action              |
|-----------|---------------------|
| ← / →     | Move Left/Right     |
| ↑ / ↓     | Move Up/Down        |
| P         | Pause / Resume      |
| R         | Restart (after Game Over) |

---

## 🛠️ Built With

- **[LÖVE2D](https://love2d.org/)** - Framework for making 2D games in Lua
- **Lua** - Lightweight scripting language
- **VS Code + Git** - Development & version control

---

## 🚀 Getting Started

1. Install [LÖVE2D](https://love2d.org/)
2. Clone this repo:
   ```bash
   git clone https://github.com/SahilLokwani77/Obstacle-Dodging-Car-Game.git
   ```
3. Run the game from the repository root:
   ```bash
   love "Obstacle Dodging Car Game"
   ```

---

## 🧪 Testing and QA

- `QA/TEST_CASES.md`: manual test cases (movement, collisions, powerups, pause, restart)
- `QA/BUG_LOG.md`: bugs found, with severity, reproduction steps and fixes
- `QA/headless_tests.lua`: automated logic tests that run `main.lua` with a mocked LÖVE API (needs plain Lua):
  ```bash
  lua QA/headless_tests.lua "Obstacle Dodging Car Game/main.lua"
  ```
  These cover game logic only, not graphics or audio output.
