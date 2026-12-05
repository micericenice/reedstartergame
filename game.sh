#!/usr/bin/env bash

clear
playerHP=100
enemyHP=100
potions=3
ranAway=false

echo "Reed Battle Start!"

while [ "$playerHP" -gt 0 ] && [ "$enemyHP" -gt 0 ] && [ "$ranAway" = false ]; do
    echo ""
    echo "Your HP: $playerHP"
    echo "Enemy HP: $enemyHP"
    echo "Potions left: $potions"
    echo "Choose your action:"
    echo "1. Attack"
    echo "2. Use Potion"
    echo "3. Run Away"

    read -r -p "Enter the number of your choice: " choice

    case "$choice" in
        1)
            playerDamage=$(( RANDOM % 11 + 10 ))
            enemyHP=$(( enemyHP - playerDamage ))
            echo "You attacked the enemy for $playerDamage damage!"
            ;;
        2)
            if [ "$potions" -gt 0 ]; then
                healAmount=$(( RANDOM % 11 + 15 ))
                playerHP=$(( playerHP + healAmount ))
                potions=$(( potions - 1 ))
                echo "You used a potion and healed for $healAmount HP!"
            else
                echo "You have no potions left!"
            fi
            ;;
        3)
            echo "You ran away from the battle!"
            ranAway=true
            ;;
        *)
            echo "Invalid choice! Please select 1, 2, or 3."
            ;;
    esac

    if [ "$enemyHP" -gt 0 ] && [ "$ranAway" = false ]; then
        enemyDamage=$(( RANDOM % 8 + 8 ))
        playerHP=$(( playerHP - enemyDamage ))
        echo "The enemy attacked you for $enemyDamage damage!"
    fi
done

echo ""
if [ "$ranAway" = true ]; then
    echo "You escaped safely!"
elif [ "$playerHP" -gt 0 ]; then
    echo "VICTORY! You defeated the enemy!"
else
    echo "GAME OVER! You were defeated."
fi
