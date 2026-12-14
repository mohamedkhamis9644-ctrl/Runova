# Runova - 2D Endless Runner (C++)

**Course:** Data Structures (CF216) - Faculty of Computers & Information Technology, Innovation University, 2026/2027

| ID | Name | Group |
|----|------|-------|
| 25030154 | Mohamed Ahmed | G12 |
| 25030162 | Mohamed Salah | G12 |
| 25030442 | Sherif Ahmed  | G7  |

Runova is a stand-alone 2D endless runner for Windows. The player runs forever, jumps over
cacti, ducks under birds and collects coins while the speed keeps increasing.
Player profiles (best score, games played) are saved to `profiles.txt`.

## Controls

| Key | Action |
|-----|--------|
| `SPACE` / `UP` / `W` | Jump (no double jump) |
| `DOWN` / `S` (hold) | Duck (on the ground) / fast-fall (in the air) |
| `P` or `ESC` | Pause / resume |
| `Q` (in pause) | Back to the main menu |
| Menu: `ENTER` play, `L` leaderboard, `S` search player, `D` delete player, `ESC` quit |

## How to build and run (Visual Studio 2019 / 2022, Windows)

No external library is needed (the game draws into a pixel buffer and uses plain Win32 to show it).
Install Visual Studio with the workload **Desktop development with C++**, then:

**Option A - ready-made solution (easiest)**
1. Double-click **`Runova.sln`** (if Visual Studio asks to retarget / upgrade, accept the defaults).
2. Choose **Debug** or **Release** and **x64** (or x86) in the toolbar.
3. Press **Ctrl + F5** (Start Without Debugging). The game window opens.

**Option B - build your own project**
1. `File > New > Project > Empty Project` (C++), name it `Runova`.
2. In *Solution Explorer*: right-click **Source Files > Add > Existing Item** and select **all
   files inside the `src` folder** (`.cpp` and `.h`). Do NOT add the `tests` or `tools` folders.
3. Press **Ctrl + F5**. No special settings are needed (the Windows subsystem is selected in the code).

Alternative: `File > Open > Folder...` on this directory (uses `CMakeLists.txt`) and run the `Runova` target.

`profiles.txt` is created in the working directory (the project folder when you run from Visual Studio).

## Tests (console programs)

Open **x64 Native Tools Command Prompt for VS** in this folder and run `run_tests.bat`
(or on Linux/macOS: `./run_tests.sh`). It builds and runs:

* `tests/test_datastructures.cpp` - Queue, Stack, LinkedList, HashTable, merge sort, name validation, file loading (37 test cases)
* `tests/test_game.cpp` - screens, gameplay rules, saving, search, delete, leaderboard and an autopilot "playability" test (23 test cases)

Results of our run are in `docs/test_results_*.txt` (60 / 60 passed).

## Data structures used (all written by hand - no STL containers)

| Structure | File | Used for |
|-----------|------|----------|
| Linked list | `src/LinkedList.h` | Obstacles / coins currently on screen (insert at the end, delete anywhere) |
| Queue (circular array) | `src/Queue.h` | Upcoming obstacle patterns waiting to be spawned (FIFO) |
| Stack (linked) | `src/Stack.h` | Screen navigation (Menu > Name > Playing > Paused ...) |
| Hash table (chaining) | `src/PlayerData.h/.cpp` | Player profiles searched by name |
| Merge sort | `src/Sorting.h` | Leaderboard ranking |

## Project layout

```
Runova.sln / Runova.vcxproj   Visual Studio solution (open this)
src/        game source
  main_win32.cpp   Windows window, keyboard, 60 updates/second loop
  Game.h/.cpp      game rules, screens, level generator, drawing of the scenes
  Renderer.h/.cpp  software renderer + built-in bitmap font
  LinkedList.h  Queue.h  Stack.h  Sorting.h  PlayerData.h/.cpp   data structures
tests/      unit tests + autopilot bot
tools/      make_screenshots.cpp (renders real game frames without a window)
docs/       report screenshots, test results, logo
DEFENSE_GUIDE.md   study notes for the individual discussion
```
