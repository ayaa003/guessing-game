#!/bin/bash

function count_files {
    find . -maxdepth 1 -type f | wc -l
}

function check_guess {
    if [ "$1" -lt "$2" ]; then
        echo "Your guess is too low. Try again."
    elif [ "$1" -gt "$2" ]; then
        echo "Your guess is too high. Try again."
    else
        echo "Congratulations! Your guess is correct!"
        return 0
    fi
    return 1
}

echo "Welcome to the Guessing Game!"
echo "How many files are in the current directory?"

correct=$(count_files)

while true
do
    read -p "Enter your guess: " guess

    if ! [[ "$guess" =~ ^[0-9]+$ ]]; then
        echo "Please enter a valid number."
    else
        check_guess "$guess" "$correct"
        if [ $? -eq 0 ]; then
            break
        fi
    fi
done

echo "Thank you for playing!"
