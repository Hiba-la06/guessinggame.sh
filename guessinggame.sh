#!/usr/bin/env bash

# Count regular files directly inside the current directory.
count_files() {
    find . -maxdepth 1 -type f | wc -l | tr -d ' '
}

correct_count=$(count_files)

echo "Welcome to the Guessing Game!"
echo "How many files are in the current directory?"

while true
do
    read -r -p "Enter your guess: " guess

    if [[ ! "$guess" =~ ^[0-9]+$ ]]
    then
        echo "Please enter a non-negative integer."
        continue
    fi

    if [[ "$guess" -lt "$correct_count" ]]
    then
        echo "Your guess is too low. Try again."
    elif [[ "$guess" -gt "$correct_count" ]]
    then
        echo "Your guess is too high. Try again."
    else
        echo "Congratulations! $guess is the correct number of files."
        break
    fi
done
