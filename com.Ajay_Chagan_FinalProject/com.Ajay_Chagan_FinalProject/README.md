# Rainbow Connect 3

**Rainbow Connect 3** is a single-player twist on the classic Connect 4 board game, built for iOS using **SwiftUI** and the **MVVM (Model-View-ViewModel)** architectural pattern.

Instead of playing with just one color, players compete using two alternating chip colors. Requiring careful planning to align three matching colors in a row before the CPU does.

---

## 🎮 How to Play

1. **Objective:** Be the first player to connect **3 chips of the exact same color** in a row—horizontally, vertically, or diagonally.
2. **Taking Turns:** Tap any column on the 6×7 grid to drop the active chip into the lowest available slot.
3. **Winning & Draws:**
   * If you connect 3 matching chips (e.g., 3 Reds or 3 Yellows), you win!
   * If the CPU connects 3 matching chips (e.g., 3 Blues or 3 Greens), the CPU wins.
   * If all 42 slots fill up with no 3-in-a-row, the game ends in a draw.
4. **Restarting:** Tap the **New Game** button at any time to clear the board and reset the turn order.

---

## 🎨 The Alternating Color System

Unlike traditional grid games where each player only controls one color, **Rainbow Connect 3** splits four colors between two players and cycles through them one turn at a time:

| Turn Order | Chip Color | Owner |
| :---: | :---: | :---: |
| **1** | 🔴 Red | **You (Human)** |
| **2** | 🔵 Blue | **CPU** |
| **3** | 🟡 Yellow | **You (Human)** |
| **4** | 🟢 Green | **CPU** |

* **Continuous Cycle:** After Green is played, the cycle loops back to Red (`Red → Blue → Yellow → Green → Red...`).
* **Color-Specific Matches:** Because your chips alternate between **Red** and **Yellow** on every other turn, you cannot mix colors to win—a winning line must consist of 3 **Red** chips *or* 3 **Yellow** chips (and likewise 3 **Blue** or 3 **Green** chips for the CPU).

---

## 🏗️ Project Architecture (MVVM)

This project follows the **Model-View-ViewModel** pattern to keep game rules completely separate from the user interface:

* **`ChipColor.swift` (Model):** Defines the core data structures (`ChipColor`, `Player`, and `Slot`) and maps each color to its respective owner.
* **`Connect4ViewModel.swift` (ViewModel):** Manages the 6×7 board state, tracks the 4-color turn index, handles CPU move timing, and evaluates the 3-in-a-row win condition.
* **`ContentView.swift` (View):** Renders the interactive SwiftUI grid, color legend, turn indicator banner, and New Game button.
* **`com_Ajay_Chagan_FinalProjectApp.swift` (App Entry):** The `@main` entry point that launches the app into `ContentView`.
