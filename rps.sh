#!/bin/bash
# Rock, Paper, Scissors against the computer

# Scores start at 0
player_score=0
computer_score=0

# Turns a number into the weapon name
weapon_name() {
    case $1 in
        1) echo "Rock" ;;
        2) echo "Paper" ;;
        3) echo "Scissors" ;;
    esac
}

echo "Welcome to Bash Battle!"

# Keep playing until the player quits
while true
do
    echo
    echo "1) Rock"
    echo "2) Paper"
    echo "3) Scissors"
    echo "Q) Quit"
    read -p "Your choice: " choice

    # Check what the player typed
    case $choice in
        1|2|3) ;;
        q|Q) break ;;
        *) echo "Please enter 1, 2, 3, or Q."; continue ;;
    esac

    # Computer picks a random number from 1 to 3
    computer=$((RANDOM % 3 + 1))

    echo "You chose: $(weapon_name $choice)"
    echo "Computer chose: $(weapon_name $computer)"

    # Decide the winner and add to the score
    if [[ $choice -eq $computer ]]; then
        echo "IT'S A TIE!"
    elif [[ $choice -eq 1 && $computer -eq 3 ]] ||
         [[ $choice -eq 2 && $computer -eq 1 ]] ||
         [[ $choice -eq 3 && $computer -eq 2 ]]; then
        echo "YOU WIN!"
        player_score=$((player_score + 1))
    else
        echo "YOU LOSE!"
        computer_score=$((computer_score + 1))
    fi

    echo "Score - You: $player_score  Computer: $computer_score"
done

echo
echo "Final score - You: $player_score  Computer: $computer_score"
echo "Thanks for playing!"
