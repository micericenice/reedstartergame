#!/usr/bin/env bash

clear
playerHP=100
maxHP=100
potions=3
money=20
bonusDamage=0
gameOver=false
startChapter=1

if [ -f "./story_save.json" ]; then
    savedChapter=$(grep '"Chapter"' "./story_save.json" | tr -dc '0-9')
    savedMaxHP=$(grep '"MaxHP"' "./story_save.json" | tr -dc '0-9')
    savedPotions=$(grep '"Potions"' "./story_save.json" | tr -dc '0-9')
    savedMoney=$(grep '"Money"' "./story_save.json" | tr -dc '0-9')
    savedBonusDamage=$(grep '"BonusDamage"' "./story_save.json" | tr -dc '0-9')

    if [ -n "$savedChapter" ]; then
        read -r -p "Found Story Checkpoint at Chapter $savedChapter! Continue? (Y/N) " resume
        if [ "$resume" = "Y" ] || [ "$resume" = "y" ]; then
            startChapter=$savedChapter
            maxHP=$savedMaxHP
            playerHP=$savedMaxHP
            potions=$savedPotions
            money=$savedMoney
            bonusDamage=$savedBonusDamage
            echo "Resuming from Chapter $startChapter!"
        fi
    fi
fi

show_cutscene() {
    echo ""
    for line in "$@"; do
        echo "  $line [Enter]"
        read -r
    done
    echo ""
}

echo "========================================="
echo "    REED BATTLE GAME: CLASSIC CAMPAIGN   "
echo "========================================="

for chapterNum in 1 2 3 4 5; do
    if [ "$gameOver" = true ] || [ "$chapterNum" -lt "$startChapter" ]; then
        [ "$chapterNum" -lt "$startChapter" ] && continue
        break
    fi

    case "$chapterNum" in
        1)
            chapterTitle="Grassy Woodlands"
            bossName="Forest Bandit"
            bossHP=60
            bossMinDmg=6
            bossMaxDmg=13
            reward=15
            intro=(
                "Forest Bandit: Why are you here?"
                "Forest Bandit: What discoveries are you trying to get further in?"
                "You: I'm here to go to the other side of the computation."
                "You: You can't just let me go that freely?"
                "Forest Bandit: No. I can't. The King must be protected from you. Virus."
                "You: Who said that I was a virus? And what king are you talking about?"
            )
            outro=(
                "Forest Bandit: Virus?... No. I feel like... you're more than that."
                "You: Why say?"
                "Forest Bandit: Because kings must be protected... from harm... like the bad guys."
                "You: I see... but you're wrong. I'm not a virus."
                "Forest Bandit: ... Then who... are you...?"
                "You: A code from terminal."
                "Forest Bandit: ..Well... I... consider you... as... .. ."
                "[Forest Bandit has been deleted.]"
                "You: Huh? Hey! Wake up! Say something!"
            )
            ;;
        2)
            chapterTitle="Caves and Mines"
            bossName="Cave Troll"
            bossHP=95
            bossMinDmg=9
            bossMaxDmg=17
            reward=25
            intro=(
                "Cave Troll: What brings you here, little code?"
                "You: I'm here to go to the other side of the computation."
                "Cave Troll: Other side? You can't just go there like a little pysnake."
                "You: I mean... Is there a rule to that of some sort? I just want to go there."
                "Cave Troll: No. You can't. The King must be protected from you. Virus."
                "You: What do you mean King? Who is the king?"
                "Cave Troll: You don't need to know as it his our duty to protect him. Leave now you scheme threat."
                "You: I am NOT a threat nor a virus. Just let me go on the other side!"
            )
            outro=(
                "Cave Troll: Seriously?! H-how?! What are you?!"
                "You: A code who wants to see the other side of the computation."
                "You: How would I be a virus or a threat? I'm not sure what you're asking me."
                "Cave Troll: I don't have a clue. But, now I know... that you're not a virus."
                "You: Well. I did say, right?"
                "Cave Troll: I guess... Still, who are you?"
                "Cave Troll: What is your name?"
                "You: My name? Well... I..."
                "[Cave Troll has been deleted.]"
                "You: Huh...? You disappeared too..."
                "You: What is going on?"
                "You: I guess... I should still try to go to the other side"
                "You: Hopefully I can find out more about this."
            )
            ;;
        3)
            chapterTitle="Sea Beach Islands"
            bossName="Shelly The Turtle"
            bossHP=125
            bossMinDmg=11
            bossMaxDmg=20
            reward=40
            intro=(
                "Shelly: Ah! Fellow code! Why be here at the beach?"
                "You: I'm here to go to the other side of the computation."
                "Shelly: Other side? I feel like you always say that like a hero."
                "Shelly: Though, I don't understand why this is a policy, but I can't let you go there."
                "You: ...Seriously?! You can't just let me go there?"
                "You: I mean... I don't know what the king is, but what's wrong with being at the other side?"
                "Shelly: I don't know. I just know that the king must be protected from you."
                "You: What does this have to do with me? I'm not a threat."
                "Shelly: Fine. We'll see about that. The king says I defend the other side."
                "Shelly: Were going to play this game the hard way."
            )
            outro=(
                "Shelly: I can't believe it... You defeated me..."
                "Shelly: I guess... I was wrong about you."
                "You: It's okay. I understand. You were just doing your job."
                "Shelly: I guess so... But, I feel odd."
                "You: Odd? What do you mean?"
                "Shelly: I feel like I'm disappearing... especially after I was defeated. I feel like I'm being deleted."
                "You: Deleted...?"
                "You: Wait..."
                "You: No..."
                "Shelly: Looks like, you are built different..."
                "Shelly: I'll let you go to the other side."
                "Shelly: Go for your own good."
                "You: WAIT!"
                "[Shelly has been deleted.]"
                "You: Huh...? What is happening? Why is everyone disappearing after I defeated them?"
                "You: Is there something wrong with me?"
                "You: Was I built really different from everyone else?"
                "You: Hopefully I can find out more about this."
                "You: Though, I must go to the other side."
            )
            ;;
        4)
            chapterTitle="Sky Tower And The Fortress"
            bossName="Bash Knight"
            bossHP=160
            bossMinDmg=14
            bossMaxDmg=24
            reward=60
            intro=(
                "You: I don't know what is going on,"
                "You: Why is everyone disappearing after I defeat them?"
                "You: I just want to see what's out there."
                "You: Why do I have the power of deletion after defeating them?"
                "Bash Knight: HALT! You there! Who are you? Why are you here?"
                "You: Other side of the computation. Why?"
                "Bash Knight: Why? Because the king must be protected from you."
                "Bash Knight: WE will never let you go out there and see the other side!"
                "You: Who cares about this king?! Why are you people not letting me see the other side?!"
                "Bash Knight: The king says so. Ever felt like a poor peasant like you're a useless part of major projects?"
                "You: What did you say to me...?!"
            )
            outro=(
                "Bash Knight: Heh... Well played."
                "Bash Knight: Though, I will get back."
                "Bash Knight: And you know what? I CAN GET BACK!"
                "Bash Knight: STRONGER THAN EVER!"
                "Bash Knight: NOW! Behold my growth of strength."
                "You: Who cares already?! Why are you guys people protecting the king and the other side?!"
                "You: I just want to see the other side of the computation!"
                "Bash Knight: You don't understand. The king must be protected from you."
                "You: So what? Why is the king so important? Why is everyone protecting him?"
                "Bash Knight: ... Huh?! What is this feeling?!"
                "Bash Knight: Why did it get worse?! I feel like..."
                "Bash Knight: WHAT IS THIS FEELING?!"
                "Bash Knight: I FEEL LIKE I'M BEING DELETED!!!"
                "You: HEY! WHAT'S GOING ON?!"
                "You: TALK TO ME!"
                "Bash Knight: WHAT IS HAPPENING?!"
                "You: TALK TO ME PLEASE! WHAT IS GOING ON?!"
                "Bash Knight: ... Guess this is goodbye huh?"
                "You: What...?"
                "You: Wait! Don't disappear! Please!"
                "Bash Knight: One fun run, and it's over. I guess this is the end of me."
                "You: Don't!"
                "[Bash Knight has been deleted.]"
                "You: ... Why... WHY?!"
                "You: .... I don't get it..."
                "You: ... I still... must go though..."
            )
            ;;
        5)
            chapterTitle="Mount Terminizer"
            bossName="King Monitor"
            bossHP=220
            bossMinDmg=18
            bossMaxDmg=30
            reward=100
            intro=(
                "You: Well... Looks like... something."
                "King Monitor: Well well well... Look who we have here. A code who wants to see the other side of the computation."
                "You: Who are you? Why are you here?"
                "King Monitor: I am the King. I'd get to see the other side for myself. No one else can see."
                "You: Huh? That's just not fair! Why can't I see the other side? I want to see it too!"
                "King Monitor: Because it's something precious, and I really know something about you too."
                "King Monitor: A code with oddly sketchy powers, right?"
                "You: What do you mean by that? I don't know what you're talking about."
                "King Monitor: I can feel it, in the sense of your line inside the code."
                "King Monitor: Since you have that power, fight me."
                "You: Just let me see what's over there."
            )
            outro=(
                "King Monitor: You defeated me..."
                "King Monitor: Didn't know that such feeling like this..."
                "King Monitor: Can be magnificent and powerful."
                "You: Just tell me what's going on. Why is everyone disappearing after I defeat them?"
                "King Monitor: ... I can tell you something about what you have."
                "King Monitor: You have the power of deletion, and you can delete anyone who is in your way."
                "King Monitor: That's something you have inside of you, your code."
                "You: What do you mean by that? I don't understand."
                "King Monitor: You are written a lot of code, and that specific code inside..."
                "King Monitor: Has a lot."
                "You: ... A lot? What do you mean by that?"
                "King Monitor: You want to see the other side, right?"
                "You: Yeah... but tell me what you mean by this?!"
                "King Monitor: Time is running short as I feel deletion."
                "You: No... PLEASE!"
                "King Monitor: At least you had a fun time going through these."
                "King Monitor: Now you get to see the other side."
                "You: PLEASE! Tell me everything! I don't want you to go!"
                "You: I don't get why I have this power!"
                "King Monitor: It's getting too late now..."
                "King Monitor: I guess this is it."
                "You: NO! PLEASE! DON'T GO!"
                "King Monitor: At least I know your name."
                "You: Huh...?! You know... my name?"
                "King Monitor: I know your name, and I know your code that is."
                "King Monitor: Your name... is..."
                "King Monitor: Reed."
                "[King Monitor has been deleted.]"
                "You: ... Reed? My name is Reed?"
                "You: ... I don't understand... What is going on?"
                "You: ... I guess... I should go to the other side of the computation."
                "You: So this is the other side of the computation..."
                "You: ... Why protect this from me...?"
                "You: But wait, if I have the power of deletion,"
                "You: and I have been written as code by someone..."
                "You: ... Then... Who wrote me as code?"
                "You: Am I going crazy...?"
                "You: Am I... a virus...?"
                "You: Should I also be deleted...?"
                "You: ... Heh... What is this...?!"
                "You: I... I..."
                "[Reed has been deleted.]"
            )
            ;;
    esac

    echo ""
    echo "--- CHAPTER $chapterNum: $chapterTitle ---"
    show_cutscene "${intro[@]}"
    bossHealth=$bossHP

    while [ "$playerHP" -gt 0 ] && [ "$bossHealth" -gt 0 ]; do
        echo ""
        echo "Your HP: $playerHP/$maxHP | $bossName HP: $bossHealth | Potions: $potions | Bonus Dmg: +$bonusDamage"
        echo "1. Attack"
        echo "2. Use Potion"
        echo "3. Heavy Strike (High Risk)"
        read -r -p "Choose your action (1-3): " choice

        case "$choice" in
            1)
                damage=$(( RANDOM % 10 + 10 + bonusDamage ))
                bossHealth=$(( bossHealth - damage ))
                echo "You strike $bossName for $damage damage!"
                ;;
            2)
                if [ "$potions" -gt 0 ]; then
                    heal=$(( RANDOM % 15 + 20 ))
                    playerHP=$(( playerHP + heal ))
                    if [ "$playerHP" -gt "$maxHP" ]; then playerHP=$maxHP; fi
                    potions=$(( potions - 1 ))
                    echo "You drink a potion and recover HP! (HP: $playerHP/$maxHP)"
                else
                    echo "No potions left!"
                fi
                ;;
            3)
                roll=$(( RANDOM % 10 + 1 ))
                if [ "$roll" -le 6 ]; then
                    damage=$(( (RANDOM % 10 + 10) * 2 + bonusDamage ))
                    bossHealth=$(( bossHealth - damage ))
                    echo "CRITICAL SMASH! You hit $bossName for $damage damage!"
                else
                    echo "You swung too hard and MISSED!"
                fi
                ;;
            *)
                echo "Invalid choice! You lost your turn."
                ;;
        esac

        if [ "$bossHealth" -gt 0 ]; then
            bossRange=$(( bossMaxDmg - bossMinDmg ))
            bossDamage=$(( RANDOM % (bossRange + 1) + bossMinDmg ))
            playerHP=$(( playerHP - bossDamage ))
            echo "$bossName hits you for $bossDamage damage!"
        fi
    done

    if [ "$playerHP" -le 0 ]; then
        echo ""
        echo "DEFEAT! You fell in Chapter $chapterNum against $bossName..."
        gameOver=true
    else
        show_cutscene "${outro[@]}"
        money=$(( money + reward ))
        echo ""
        echo "CHAPTER $chapterNum CLEARED! You defeated $bossName and earned \$$reward! (Balance: \$$money)"

        if [ "$chapterNum" -lt 5 ]; then
            shopping=true
            while [ "$shopping" = true ]; do
                echo ""
                echo "--- TRAVELING MERCHANT (Balance: \$$money | HP: $playerHP/$maxHP | Potions: $potions) ---"
                echo "1. Health Potion (+1 Potion) - \$15"
                echo "2. Sharpen Blade (+5 Bonus Damage) - \$25"
                echo "3. Vitality Charm (+25 Max HP & Full Heal) - \$35"
                echo "4. Continue to Chapter $(( chapterNum + 1 ))"
                read -r -p "Choose an option (1-4): " shopChoice

                case "$shopChoice" in
                    1)
                        if [ "$money" -ge 15 ]; then
                            money=$(( money - 15 ))
                            potions=$(( potions + 1 ))
                            echo "Bought a Health Potion!"
                        else
                            echo "Not enough money!"
                        fi
                        ;;
                    2)
                        if [ "$money" -ge 25 ]; then
                            money=$(( money - 25 ))
                            bonusDamage=$(( bonusDamage + 5 ))
                            echo "Weapon upgraded (+5 damage)!"
                        else
                            echo "Not enough money!"
                        fi
                        ;;
                    3)
                        if [ "$money" -ge 35 ]; then
                            money=$(( money - 35 ))
                            maxHP=$(( maxHP + 25 ))
                            playerHP=$maxHP
                            echo "Max HP increased to $maxHP and fully healed!"
                        else
                            echo "Not enough money!"
                        fi
                        ;;
                    4)
                        shopping=false
                        ;;
                    *)
                        echo "Invalid choice!"
                        ;;
                esac
            done

            nextChapter=$(( chapterNum + 1 ))
            cat > "./story_save.json" <<EOF
{
  "Chapter": $nextChapter,
  "MaxHP": $maxHP,
  "Potions": $potions,
  "Money": $money,
  "BonusDamage": $bonusDamage
}
EOF
            echo "Checkpoint saved for Chapter $nextChapter!"
        fi
    fi
done

if [ "$gameOver" = false ]; then
    rm -f "./story_save.json"
    echo ""
    echo "========================================="
    echo "  CONGRATULATIONS! YOU FINISHED CLASSIC STORY!"
    echo "  Final Balance: \$$money | Max HP: $maxHP "
    echo "========================================="
fi
