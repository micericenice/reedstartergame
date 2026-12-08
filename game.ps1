Clear-Host

function Save-Game {
    @{
        Money = $money
        Potions = $potions
        BonusDamage = $bonusDamage
    } | ConvertTo-Json | Set-Content ".\save.json"
}

$playerHP = 100
$enemyHP = 100
$potions = 3
$money = 20
$reward = 10
$isPlaying = $true
$bonusDamage = 0
$enemyName = "Enemy"
$ranAway = $false

if (Test-Path ".\save.json") {
    $loaded = Get-Content ".\save.json" | ConvertFrom-Json
    $money = $loaded.Money
    $potions = $loaded.Potions
    $bonusDamage = $loaded.BonusDamage
    Write-Host "Loaded saved progress! (Balance: `$$money)" -ForegroundColor Cyan
}

Write-Host "===============================" -ForegroundColor Cyan
Write-Host   "Welcome to Reed Battle Game!"  -ForegroundColor Yellow
Write-Host "===============================" -ForegroundColor Cyan

while ($isPlaying) {
    Write-Host "`n=== MAIN MENU (Balance: `$$money | Potions: $potions | Bonus Dmg: +$bonusDamage) ===" -ForegroundColor Cyan
    Write-Host "1. Battle an Opponent"
    Write-Host "2. Visit Shop"
    Write-Host "3. Quit Game"
    Write-Host "4. Story Mode (5 Chapters)"
    Write-Host "5. Reset Save Data"
    $menuChoice = Read-Host "Choose an option (1-5)"

    switch ($menuChoice) {
        "1" {
            $playerHP = 100
            $ranAway = $false

            Write-Host "`nChoose your opponent:" -ForegroundColor Cyan
            Write-Host "1. Goblin (Easy)" -ForegroundColor Green
            Write-Host "2. Orc (Medium)" -ForegroundColor Yellow
            Write-Host "3. Dragon (Hard)" -ForegroundColor Red
            $enemyChoice = Read-Host "Enter the number of your choice (1-3)"

            switch ($enemyChoice) {
                1 {
                    $enemyName = "Goblin"
                    $enemyHP = 50
                    $reward = 10
                }
                2 {
                    $enemyName = "Orc"
                    $enemyHP = 100
                    $reward = 25
                }
                3 {
                    $enemyName = "Dragon"
                    $enemyHP = 150
                    $reward = 50
                }
                default {
                    Write-Host "Invalid choice! Defaulting to Goblin." -ForegroundColor Red
                    $enemyName = "Goblin"
                    $enemyHP = 50
                    $reward = 10
                }
            }

            while ($playerHP -gt 0 -and $enemyHP -gt 0 -and -not $ranAway) {
                Write-Host "`nYour HP: $playerHP | Enemy HP: $enemyHP | Potions: $potions" -ForegroundColor Green
                Write-Host "Choose your action:"
                Write-Host "1. Attack"
                Write-Host "2. Use Potion"
                Write-Host "3. Run"
                Write-Host "4. Heavy Strike (High Risk)"

                $choice = Read-Host "Enter the number of your choice"

                switch ($choice) {
                    1 {
                        $damage = (Get-Random -Minimum 10 -Maximum 20) + $bonusDamage
                        $enemyHP -= $damage
                        Write-Host "You attacked the $enemyName for $damage damage!" -ForegroundColor Yellow
                    }
                    2 {
                        if ($potions -gt 0) {
                            $heal = Get-Random -Minimum 15 -Maximum 25
                            $playerHP += $heal
                            $potions--
                            Write-Host "You used a potion and healed for $heal HP!" -ForegroundColor Green
                        } else {
                            Write-Host "You have no potions left!" -ForegroundColor Red
                        }
                    }
                    3 {
                        Write-Host "You ran away from the battle!" -ForegroundColor Red
                        $ranAway = $true
                    }
                    4 {
                        $roll = Get-Random -Minimum 1 -Maximum 11
                        if ($roll -le 6) {
                            $damage = ((Get-Random -Minimum 10 -Maximum 20) * 2) + $bonusDamage
                            $enemyHP -= $damage
                            Write-Host "CRITICAL SMASH! You hit the $enemyName for $damage damage!" -ForegroundColor Cyan
                        } else {
                            Write-Host "You swung too hard and MISSED!" -ForegroundColor DarkGray
                        }
                    }
                    default {
                        Write-Host "Invalid choice! Please select a valid action." -ForegroundColor Red
                    }
                }

                if ($enemyHP -gt 0 -and -not $ranAway) {
                    $enemyDamage = Get-Random -Minimum 5 -Maximum 15
                    $playerHP -= $enemyDamage
                    Write-Host "The enemy attacked you for $enemyDamage damage!" -ForegroundColor Red
                }
            }

            if ($ranAway) {
                Write-Host "`nYou escaped safely! (Balance: `$$money)" -ForegroundColor Cyan
            } elseif ($playerHP -gt 0) {
                $money += $reward
                Write-Host "`nVICTORY! You defeated the $enemyName and won `$$reward! (Balance: `$$money)" -ForegroundColor Green
            } else {
                $money -= $reward
                if ($money -lt 0) { $money = 0 }
                Write-Host "`nGAME OVER! You lost `$$reward... (Balance: `$$money)" -ForegroundColor Red
            }

            Save-Game
        }
        "2" {
            Write-Host "`n--- ITEM SHOP (Balance: `$$money) ---" -ForegroundColor Yellow
            Write-Host "1. Health Potion (+1 Potion) - `$10"
            Write-Host "2. Sharpened Sword (+4 Attack Damage) - `$15"
            Write-Host "3. Leave Shop"
            $shopChoice = Read-Host "What would you like to buy?"

            if ($shopChoice -eq "1" -and $money -ge 10) {
                $money -= 10
                $potions++
                Write-Host "Bought a Health Potion!" -ForegroundColor Green
            } elseif ($shopChoice -eq "2" -and $money -ge 15) {
                $money -= 15
                $bonusDamage += 4
                Write-Host "Upgraded your sword (+4 damage)!" -ForegroundColor Green
            } elseif ($shopChoice -eq "1" -or $shopChoice -eq "2") {
                Write-Host "Not enough money!" -ForegroundColor Red
            }

            Save-Game
        }
        "3" {
            Write-Host "Thanks for playing! Final Balance: `$$money" -ForegroundColor Yellow
            $isPlaying = $false
        }
        "4" {
            if (Test-Path ".\story.ps1") {
                & .\story.ps1
            } else {
                Write-Host "story.ps1 not found in this folder!" -ForegroundColor Red
            }
        }
        "5" {
            Remove-Item ".\save.json" -ErrorAction SilentlyContinue
            $money = 20
            $potions = 3
            $bonusDamage = 0
            Write-Host "Save data reset to defaults!" -ForegroundColor Yellow
        }
        default {
            Write-Host "Invalid choice! Pick 1, 2, 3, 4, or 5." -ForegroundColor Red
        }
    }
}
