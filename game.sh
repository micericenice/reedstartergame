

clear
playerHP=100
enemyHP=100
potions=3
money=20
reward=10
isPlaying=true
bonusDamage=0
enemyName="Enemy"
ranAway=false

echo "==============================="
echo "  Welcome to Reed Battle Game! "
echo "==============================="

while [ "$isPlaying" = true ]; do
    echo ""
    echo "=== MAIN MENU (Balance: \$$money | Potions: $potions | Bonus Dmg: +$bonusDamage) ==="
    echo "1. Battle an Opponent"
    echo "2. Visit Shop"
    echo "3. Quit Game"
    read -r -p "Choose an option (1-3): " menuChoice

    case "$menuChoice" in
        1)
            playerHP=100
            ranAway=false

            echo ""
            echo "Choose your opponent:"
            echo "1. Goblin (Easy)"
            echo "2. Orc (Medium)"
            echo "3. Dragon (Hard)"
            read -r -p "Enter the number of your choice (1-3): " enemyChoice

            case "$enemyChoice" in
                1)
                    enemyName="Goblin"
                    enemyHP=50
                    reward=10
                    ;;
                2)
                    enemyName="Orc"
                    enemyHP=100
                    reward=25
                    ;;
                3)
                    enemyName="Dragon"
                    enemyHP=150
                    reward=50
                    ;;
                *)
                    echo "Invalid choice! Defaulting to Goblin."
                    enemyName="Goblin"
                    enemyHP=50
                    ;;
            esac

            while [ "$playerHP" -gt 0 ] && [ "$enemyHP" -gt 0 ] && [ "$ranAway" = false ]; do
                echo ""
                echo "Your HP: $playerHP | Enemy HP: $enemyHP | Potions: $potions"
                echo "Choose your action:"
                echo "1. Attack"
                echo "2. Use Potion"
                echo "3. Run"
                echo "4. Heavy Strike (High Risk)"

                read -r -p "Enter the number of your choice: " choice

                case "$choice" in
                    1)
                        damage=$(( RANDOM % 10 + 10 + bonusDamage ))
                        enemyHP=$(( enemyHP - damage ))
                        echo "You attacked the $enemyName for $damage damage!"
                        ;;
                    2)
                        if [ "$potions" -gt 0 ]; then
                            heal=$(( RANDOM % 10 + 15 ))
                            playerHP=$(( playerHP + heal ))
                            potions=$(( potions - 1 ))
                            echo "You used a potion and healed for $heal HP!"
                        else
                            echo "You have no potions left!"
                        fi
                        ;;
                    3)
                        echo "You ran away from the battle!"
                        ranAway=true
                        ;;
                    4)
                        roll=$(( RANDOM % 10 + 1 ))
                        if [ "$roll" -le 6 ]; then
                            damage=$(( (RANDOM % 10 + 10) * 2 + bonusDamage ))
                            enemyHP=$(( enemyHP - damage ))
                            echo "CRITICAL SMASH! You hit the $enemyName for $damage damage!"
                        else
                            echo "You swung too hard and MISSED!"
                        fi
                        ;;

                    *)
                        echo "Invalid choice! Please select a valid action."
                        ;;
                esac

                if [ "$enemyHP" -gt 0 ] && [ "$ranAway" = false ]; then
                    enemyDamage=$(( RANDOM % 10 + 5 ))
                    playerHP=$(( playerHP - enemyDamage ))
                    echo "The enemy attacked you for $enemyDamage damage!"
                fi
            done

            echo ""
            if [ "$ranAway" = true ]; then
                echo "You escaped safely! (Balance: \$$money)"
            elif [ "$playerHP" -gt 0 ]; then
                money=$(( money + reward ))
                echo "VICTORY! You defeated the $enemyName and won \$$reward! (Balance: \$$money)"
            else
                money=$(( money - reward ))
                if [ "$money" -lt 0 ]; then
                    money=0
                fi
                echo "GAME OVER! You lost \$$reward... (Balance: \$$money)"
            fi
            ;;
        2)
            echo ""
            echo "--- ITEM SHOP (Balance: \$$money) ---"
            echo "1. Health Potion (+1 Potion) - \$10"
            echo "2. Sharpened Sword (+4 Attack Damage) - \$15"
            echo "3. Leave Shop"
            read -r -p "What would you like to buy? " shopChoice

            if [ "$shopChoice" = "1" ] && [ "$money" -ge 10 ]; then
                money=$(( money - 10 ))
                potions=$(( potions + 1 ))
                echo "Bought a Health Potion!"
            elif [ "$shopChoice" = "2" ] && [ "$money" -ge 15 ]; then
                money=$(( money - 15 ))
                bonusDamage=$(( bonusDamage + 4 ))
                echo "Upgraded your sword (+4 damage)!"
            elif [ "$shopChoice" = "1" ] || [ "$shopChoice" = "2" ]; then
                echo "Not enough money!"
            fi
            ;;
        3)
            echo "Thanks for playing! Final Balance: \$$money"
            isPlaying=false
            ;;
        *)
            echo "Invalid choice! Pick 1, 2, or 3."
            ;;
    esac
done