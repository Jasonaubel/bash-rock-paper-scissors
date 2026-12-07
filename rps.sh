#!/bin/bash
# Welcome message
echo "Welcome to Bash Battle!"

# Menu
echo "1) Rock"
echo "2) Paper"
echo "3) Scissors"
echo "Q) Quit"
read -p "Your choice: " choice
# Check what the player typed
case $choice in
    1|2|3) ;;
    q|Q) echo "Goodbye!"; exit ;;
    *) echo "Please enter 1, 2, 3, or Q."; exit ;;
esac

# Turns a number into the weapon name
weapon_name() {
    case $1 in
        1) echo "Rock" ;;
        2) echo "Paper" ;;
        3) echo "Scissors" ;;
    esac
}

# Computer picks a random number from 1 to 3
computer=$((RANDOM % 3 + 1))

echo "You chose: $(weapon_name $choice)"
echo "Computer chose: $(weapon_name $computer)"
# Decide the winner
if [[ $choice -eq $computer ]]; then
    echo "IT'S A TIE!"
elif [[ $choice -eq 1 && $computer -eq 3 ]] ||
     [[ $choice -eq 2 && $computer -eq 1 ]] ||
     [[ $choice -eq 3 && $computer -eq 2 ]]; then
    echo "YOU WIN!"
else
    echo "YOU LOSE!"
fi
