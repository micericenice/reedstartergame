Clear-Host
$playerHP = 100
$enemyHP = 100
$potions = 3
$ranAway = $false

Write-Host "===============================" -ForegroundColor Cyan
Write-Host   "Welcome to Reed Battle Game!"  -ForegroundColor Yellow
Write-Host "===============================" -ForegroundColor Cyan

while ($playerHP -gt 0 -and $enemyHP -gt 0) {
    Write-Host "`nYour HP: $playerHP | Enemy HP: $enemyHP | Potions: $potions" -ForegroundColor Green
    Write-Host "Choose your action:"
    Write-Host "1. Attack"
    Write-Host "2. Use Potion"
    Write-Host "3. Run"

    $choice = Read-Host "Enter the number of your choice"

    switch ($choice) {
        1 {
            $damage = Get-Random -Minimum 10 -Maximum 20
            $enemyHP -= $damage
            Write-Host "You attacked the enemy for $damage damage!" -ForegroundColor Yellow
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
        default {
            Write-Host "Invalid choice! Please select a valid action." -ForegroundColor Red
        }
    }

    if ($enemyHP -gt 0) {
        $enemyDamage = Get-Random -Minimum 5 -Maximum 15
        $playerHP -= $enemyDamage
        Write-Host "The enemy attacked you for $enemyDamage damage!" -ForegroundColor Red
    }
}

if ($ranAway) {
    Write-Host "You successfully ran away from the battle!" -ForegroundColor Green
} else {
    if ($playerHP -le 0) {
        Write-Host "You have been defeated!" -ForegroundColor Red
    } else {
        Write-Host "You have defeated the enemy!" -ForegroundColor Green
    }
}