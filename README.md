# reedstartergame

A turn-based terminal RPG built in **PowerShell** and **Bash** for Hack Club Bashed, featuring both an endless Arena Mode and a 5-chapter Story Campaign.

## Features

- **Arena Mode (`game.ps1` / `game.sh`):** Battle Goblins, Orcs, and Dragons with scaled `$10` / `$25` / `$50` payouts.
- **Classic Story Campaign (`story.ps1` / `story.sh`):** Play through 5 chapters (*Grassy Woodlands* to *Mount Terminizer*) with color-coded dialogue cutscenes, unique bosses, and a Traveling Merchant.
- **Turn-Based Combat & Shop:** Use standard Attacks, high-risk Heavy Strikes, and Health Potions, and spend earned cash on permanent sword and Max HP upgrades.
- **Auto-Save & Checkpoints:** Automatically saves Arena stats (`save.json`) and Story Mode chapter checkpoints (`story_save.json`) locally inside the game folder.

## How to Play

### Windows (PowerShell)

1. Clone this repository or download the latest release files:
   ```powershell
   git clone https://github.com/micericenice/reedstartergame.git
   cd reedstartergame
   ```
2. Launch the Main Menu (includes Arena Mode, Shop, and Story Mode):
   ```powershell
   .\game.ps1
   ```
   *(Or jump straight into the 5-chapter campaign with `.\story.ps1`.)*
3. *(If Windows blocks local scripts, run `Set-ExecutionPolicy -Scope CurrentUser -ExecutionPolicy RemoteSigned` first.)*

### macOS / Linux / Git Bash (Shell)

1. Clone this repository or download `game.sh`:
   ```bash
   git clone https://github.com/micericenice/reedstartergame.git
   cd reedstartergame
   ```
2. Make the script executable and run Arena Mode:
   ```bash
   chmod +x game.sh
   ./game.sh
   ```
   *(Or jump straight into the 5-chapter campaign with `chmod +x story.sh && ./story.sh`.)*