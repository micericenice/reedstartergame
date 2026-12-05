# reedstartergame

A turn-based terminal battle game built in both **PowerShell** and **Bash** for [Hack Club Bashed](https://bashed.hackclub.com).

## Features
- Turn-based combat with Attack, Potion healing, and Run Away mechanics
- Cross-platform support for Windows (PowerShell) and macOS/Linux (Bash)

## How to Play

### Windows (PowerShell)
1. Clone this repository or download `game.ps1`.
2. Open PowerShell in the project folder.
3. Run the game:
   ```powershell
   .\game.ps1
   ```
   *(If Windows blocks local scripts, run `Set-ExecutionPolicy -Scope CurrentUser -ExecutionPolicy RemoteSigned` first.)*

### macOS / Linux / Git Bash (Shell)
1. Clone this repository or download `game.sh`.
2. Open your terminal in the project folder.
3. Make the script executable and run it:
   ```bash
   chmod +x game.sh
   ./game.sh
   ```