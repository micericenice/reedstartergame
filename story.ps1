Clear-Host
$playerHP = 100
$maxHP = 100
$potions = 3
$money = 20
$bonusDamage = 0
$gameOver = $false

$startChapter = 1

if (Test-Path ".\story_save.json") {
    $saved = Get-Content ".\story_save.json" | ConvertFrom-Json
    $resume = Read-Host "Found Story Checkpoint at Chapter $($saved.Chapter)! Continue? (Y/N)"
    if ($resume -eq "Y" -or $resume -eq "y") {
        $startChapter = $saved.Chapter
        $maxHP = $saved.MaxHP
        $playerHP = $saved.MaxHP
        $potions = $saved.Potions
        $money = $saved.Money
        $bonusDamage = $saved.BonusDamage
        Write-Host "Resuming from Chapter $startChapter!" -ForegroundColor Cyan
    }
}


function Show-Cutscene ($lines) {
    Write-Host ""
    foreach ($line in $lines) {
        if ($line.StartsWith("You:")) {
            Write-Host "  $line" -ForegroundColor Green -NoNewline
        } elseif ($line.StartsWith("[")) {
            Write-Host "  $line" -ForegroundColor Red -NoNewline
        } else {
            Write-Host "  $line" -ForegroundColor Yellow -NoNewline
        }
        Write-Host " [Enter]" -ForegroundColor DarkGray -NoNewline
        Read-Host | Out-Null
    }
    Write-Host ""
}


Write-Host "=========================================" -ForegroundColor Cyan
Write-Host "    REED BATTLE GAME: CLASSIC CAMPAIGN   " -ForegroundColor Yellow
Write-Host "=========================================" -ForegroundColor Cyan

$chapters = @(
    @{ 
        Num = 1
        Title = "Grassy Woodlands"
        Boss = "Forest Bandit"
        HP = 60; MinDmg = 6; MaxDmg = 13; Reward = 15
        IntroCutscene = @(
            "Forest Bandit: Why are you here?",
            "Forest Bandit: What discoveries are you trying to get further in?",
            "You: I'm here to go to the other side of the computation.",
            "You: You can't just let me go that freely?",
            "Forest Bandit: No. I can't. The King must be protected from you. Virus.",
            "You: Who said that I was a virus? And what king are you talking about?"
        )
        OutroCutscene = @(
            "Forest Bandit: Virus?... No. I feel like... you're more than that.",
            "You: Why say?",
            "Forest Bandit: Because kings must be protected... from harm... like the bad guys.",
            "You: I see... but you're wrong. I'm not a virus.",
            "Forest Bandit: ... Then who... are you...?",
            "You: A code from terminal.",
            "Forest Bandit: ..Well... I... consider you... as... .. .",
            "[Forest Bandit has been deleted.]",
            "You: Huh? Hey! Wake up! Say something!"
        )
    }

    @{ 
        Num = 2
        Title = "Caves and Mines"
        Boss = "Cave Troll"
        HP = 95; MinDmg = 9; MaxDmg = 17; Reward = 25
        IntroCutscene = @(
            "Cave Troll: What brings you here, little code?",
            "You: I'm here to go to the other side of the computation.",
            "Cave Troll: Other side? You can't just go there like a little pysnake.",
            "You: I mean... Is there a rule to that of some sort? I just want to go there.",
            "Cave Troll: No. You can't. The King must be protected from you. Virus.",
            "You: What do you mean King? Who is the king?",
            "Cave Troll: You don't need to know as it his our duty to protect him. Leave now you scheme threat.",
            "You: I am NOT a threat nor a virus. Just let me go on the other side!"
        )
        OutroCutscene = @(
            "Cave Troll: Seriously?! H-how?! What are you?!",
            "You: A code who wants to see the other side of the computation.",
            "You: How would I be a virus or a threat? I'm not sure what you're asking me.",
            "Cave Troll: I don't have a clue. But, now I know... that you're not a virus.",
            "You: Well. I did say, right?",
            "Cave Troll: I guess... Still, who are you?",
            "Cave Troll: What is your name?",
            "You: My name? Well... I...",
            "[Cave Troll has been deleted.]",
            "You: Huh...? You disappeared too...",
            "You: What is going on?",
            "You: I guess... I should still try to go to the other side",
            "You: Hopefully I can find out more about this."
        )
    }

    @{ 
        Num = 3
        Title = "Sea Beach Islands"
        Boss = "Shelly The Turtle"; HP = 125; MinDmg = 11; MaxDmg = 20; Reward = 40
        IntroCutscene = @(
            "Shelly: Ah! Fellow code! Why be here at the beach?",
            "You: I'm here to go to the other side of the computation.",
            "Shelly: Other side? I feel like you always say that like a hero.",
            "Shelly: Though, I don't understand why this is a policy, but I can't let you go there.",
            "You: ...Seriously?! You can't just let me go there?",
            "You: I mean... I don't know what the king is, but what's wrong with being at the other side?",
            "Shelly: I don't know. I just know that the king must be protected from you.",
            "You: What does this have to do with me? I'm not a threat.",
            "Shelly: Fine. We'll see about that. The king says I defend the other side.",
            "Shelly: Were going to play this game the hard way."
        )
        OutroCutscene = @(
            "Shelly: I can't believe it... You defeated me...",
            "Shelly: I guess... I was wrong about you.",
            "You: It's okay. I understand. You were just doing your job.",
            "Shelly: I guess so... But, I feel odd.",
            "You: Odd? What do you mean?",
            "Shelly: I feel like I'm disappearing... especially after I was defeated. I feel like I'm being deleted.",
            "You: Deleted...?",
            "You: Wait...",
            "You: No...",
            "Shelly: Looks like, you are built different...",
            "Shelly: I'll let you go to the other side.",
            "Shelly: Go for your own good."
            "You: WAIT!"
            "[Shelly has been deleted.]",
            "You: Huh...? What is happening? Why is everyone disappearing after I defeated them?",
            "You: Is there something wrong with me?",
            "You: Was I built really different from everyone else?",
            "You: Hopefully I can find out more about this."
            "You: Though, I must go to the other side."
        )
    }

    @{ 
        Num = 4
        Title = "Sky Tower And The Fortress"
        Boss = "Bash Knight"
        HP = 160; MinDmg = 14; MaxDmg = 24; Reward = 60
        IntroCutscene = @(
            "You: I don't know what is going on,",
            "You: Why is everyone disappearing after I defeat them?",
            "You: I just want to see what's out there.",
            "You: Why do I have the power of deletion after defeating them?",
            "Bash Knight: HALT! You there! Who are you? Why are you here?",
            "You: Other side of the computation. Why?",
            "Bash Knight: Why? Because the king must be protected from you.",
            "Bash Knight: WE will never let you go out there and see the other side!",
            "You: Who cares about this king?! Why are you people not letting me see the other side?!",
            "Bash Knight: The king says so. Ever felt like a poor peasant like you're a useless part of major projects?"
            "You: What did you say to me...?!"
        )
        OutroCutscene = @(
            "Bash Knight: Heh... Well played.",
            "Bash Knight: Though, I will get back.",
            "Bash Knight: And you know what? I CAN GET BACK!",
            "Bash Knight: STRONGER THAN EVER!",
            "Bash Knight: NOW! Behold my growth of strength.",
            "You: Who cares already?! Why are you guys people protecting the king and the other side?!",
            "You: I just want to see the other side of the computation!",
            "Bash Knight: You don't understand. The king must be protected from you.",
            "You: So what? Why is the king so important? Why is everyone protecting him?",
            "Bash Knight: ... Huh?! What is this feeling?!",
            "Bash Knight: Why did it get worse?! I feel like...",
            "Bash Knight: WHAT IS THIS FEELING?!",
            "Bash Knight: I FEEL LIKE I'M BEING DELETED!!!",
            "You: HEY! WHAT'S GOING ON?!",
            "You: TALK TO ME!",
            "Bash Knight: WHAT IS HAPPENING?!",
            "You: TALK TO ME PLEASE! WHAT IS GOING ON?!",
            "Bash Knight: ... Guess this is goodbye huh?",
            "You: What...?",
            "You: Wait! Don't disappear! Please!",
            "Bash Knight: One fun run, and it's over. I guess this is the end of me.",
            "You: Don't!"
            "[Bash Knight has been deleted.]",
            "You: ... Why... WHY?!",
            "You: .... I don't get it...",
            "You: ... I still... must go though..."
        )
    }

    @{ 
        Num = 5
        Title = "Mount Terminizer"
        Boss = "King Monitor";
        HP = 220; MinDmg = 18; MaxDmg = 30; Reward = 100 
        IntroCutscene = @(
            "You: Well... Looks like... something."
            "King Monitor: Well well well... Look who we have here. A code who wants to see the other side of the computation.",
            "You: Who are you? Why are you here?",
            "King Monitor: I am the King. I'd get to see the other side for myself. No one else can see.",
            "You: Huh? That's just not fair! Why can't I see the other side? I want to see it too!",
            "King Monitor: Because it's something precious, and I really know something about you too."
            "King Monitor: A code with oddly sketchy powers, right?"
            "You: What do you mean by that? I don't know what you're talking about.",
            "King Monitor: I can feel it, in the sense of your line inside the code.",
            "King Monitor: Since you have that power, fight me.",
            "You: Just let me see what's over there."
        )
        OutroCutscene = @(
            "King Monitor: You defeated me..."
            "King Monitor: Didn't know that such feeling like this..."
            "King Monitor: Can be magnificent and powerful."
            "You: Just tell me what's going on. Why is everyone disappearing after I defeat them?",
            "King Monitor: ... I can tell you something about what you have.",
            "King Monitor: You have the power of deletion, and you can delete anyone who is in your way.",
            "King Monitor: That's something you have inside of you, your code."
            "You: What do you mean by that? I don't understand.",
            "King Monitor: You are written a lot of code, and that specific code inside..."
            "King Monitor: Has a lot."
            "You: ... A lot? What do you mean by that?",
            "King Monitor: You want to see the other side, right?",
            "You: Yeah... but tell me what you mean by this?!",
            "King Monitor: Time is running short as I feel deletion.",
            "You: No... PLEASE!",
            "King Monitor: At least you had a fun time going through these.",
            "King Monitor: Now you get to see the other side.",
            "You: PLEASE! Tell me everything! I don't want you to go!",
            "You: I don't get why I have this power!",
            "King Monitor: It's getting too late now...",
            "King Monitor: I guess this is it.",
            "You: NO! PLEASE! DON'T GO!",
            "King Monitor: At least I know your name.",
            "You: Huh...?! You know... my name?",
            "King Monitor: I know your name, and I know your code that is.",
            "King Monitor: Your name... is...",
            "King Monitor: Reed.",
            "[King Monitor has been deleted.]",
            "You: ... Reed? My name is Reed?",
            "You: ... I don't understand... What is going on?",
            "You: ... I guess... I should go to the other side of the computation.",
            "You: So this is the other side of the computation...",
            "You: ... Why protect this from me...?",
            "You: But wait, if I have the power of deletion,",
            "You: and I have been written as code by someone...",
            "You: ... Then... Who wrote me as code?",
            "You: Am I going crazy...?",
            "You: Am I... a virus...?",
            "You: Should I also be deleted...?",
            "You: ... Heh... What is this...?!",
            "You: I... I...",
            "[Reed has been deleted.]"
        )
    }
)

foreach ($chapter in $chapters) {
    if ($gameOver) { break }
    if ($chapter.Num -lt $startChapter) { continue }

    Write-Host "`n--- CHAPTER $($chapter.Num): $($chapter.Title) ---" -ForegroundColor Cyan

    if ($chapter.IntroCutscene) {
        Show-Cutscene $chapter.IntroCutscene
    } elseif ($chapter.Story) {
        Show-Cutscene @($chapter.Story)
    }

    $bossHP = $chapter.HP

    while ($playerHP -gt 0 -and $bossHP -gt 0) {
        Write-Host "`nYour HP: $playerHP/$maxHP | $($chapter.Boss) HP: $bossHP | Potions: $potions | Bonus Dmg: +$bonusDamage" -ForegroundColor Green
        Write-Host "1. Attack"
        Write-Host "2. Use Potion"
        Write-Host "3. Heavy Strike (High Risk)"
        $choice = Read-Host "Choose your action (1-3)"

        switch ($choice) {
            "1" {
                $dmg = (Get-Random -Minimum 10 -Maximum 20) + $bonusDamage
                $bossHP -= $dmg
                Write-Host "You strike $($chapter.Boss) for $dmg damage!" -ForegroundColor Yellow
            }
            "2" {
                if ($potions -gt 0) {
                    $heal = Get-Random -Minimum 20 -Maximum 35
                    $playerHP = [Math]::Min($maxHP, $playerHP + $heal)
                    $potions--
                    Write-Host "You drink a potion and recover HP! (HP: $playerHP/$maxHP)" -ForegroundColor Green
                } else {
                    Write-Host "No potions left!" -ForegroundColor Red
                }
            }
            "3" {
                $roll = Get-Random -Minimum 1 -Maximum 11
                if ($roll -le 6) {
                    $dmg = ((Get-Random -Minimum 10 -Maximum 20) * 2) + $bonusDamage
                    $bossHP -= $dmg
                    Write-Host "CRITICAL SMASH! You hit $($chapter.Boss) for $dmg damage!" -ForegroundColor Cyan
                } else {
                    Write-Host "You swung too hard and MISSED!" -ForegroundColor DarkGray
                }
            }
            default {
                Write-Host "Invalid choice! You lost your turn." -ForegroundColor Red
            }
        }

        if ($bossHP -gt 0) {
            $bossDmg = Get-Random -Minimum $chapter.MinDmg -Maximum $chapter.MaxDmg
            $playerHP -= $bossDmg
            Write-Host "$($chapter.Boss) hits you for $bossDmg damage!" -ForegroundColor Red
        }
    }

    if ($playerHP -le 0) {
        Write-Host "`nDEFEAT! You fell in Chapter $($chapter.Num) against $($chapter.Boss)..." -ForegroundColor Red
        $gameOver = $true
    } else {
        if ($chapter.OutroCutscene) {
            Show-Cutscene $chapter.OutroCutscene
        }
        $money += $chapter.Reward
        Write-Host "`nCHAPTER $($chapter.Num) CLEARED! You defeated $($chapter.Boss) and earned `$$($chapter.Reward)! (Balance: `$$money)" -ForegroundColor Green

        if ($chapter.Num -lt 5) {
            $shopping = $true
            while ($shopping) {
                Write-Host "`n--- TRAVELING MERCHANT (Balance: `$$money | HP: $playerHP/$maxHP | Potions: $potions) ---" -ForegroundColor Yellow
                Write-Host "1. Health Potion (+1 Potion) - `$15"
                Write-Host "2. Sharpen Blade (+5 Bonus Damage) - `$25"
                Write-Host "3. Vitality Charm (+25 Max HP & Full Heal) - `$35"
                Write-Host "4. Continue to Chapter $($chapter.Num + 1)"
                $shopChoice = Read-Host "Choose an option (1-4)"

                if ($shopChoice -eq "1" -and $money -ge 15) {
                    $money -= 15; $potions++
                    Write-Host "Bought a Health Potion!" -ForegroundColor Green
                } elseif ($shopChoice -eq "2" -and $money -ge 25) {
                    $money -= 25; $bonusDamage += 5
                    Write-Host "Weapon upgraded (+5 damage)!" -ForegroundColor Green
                } elseif ($shopChoice -eq "3" -and $money -ge 35) {
                    $money -= 35; $maxHP += 25; $playerHP = $maxHP
                    Write-Host "Max HP increased to $maxHP and fully healed!" -ForegroundColor Green
                } elseif ($shopChoice -eq "4") {
                    $shopping = $false
                } else {
                    Write-Host "Not enough money or invalid choice!" -ForegroundColor Red
                }
            }

            @{
                Chapter = $chapter.Num + 1
                MaxHP = $maxHP
                Potions = $potions
                Money = $money
                BonusDamage = $bonusDamage
            } | ConvertTo-Json | Set-Content ".\story_save.json"
            Write-Host "Checkpoint saved for Chapter $($chapter.Num + 1)!"
        }
    }
}

if (-not $gameOver) {
    Remove-Item ".\story_save.json" -ErrorAction SilentlyContinue
    Write-Host "`n=========================================" -ForegroundColor Yellow
    Write-Host "  CONGRATULATIONS! YOU FINISHED CLASSIC STORY!" -ForegroundColor Green
    Write-Host "  Final Balance: `$$money | Max HP: $maxHP " -ForegroundColor Cyan
    Write-Host "=========================================" -ForegroundColor Yellow
}