#!/bin/bash

count=$(ls -1 | wc -l)

guess=-1

while [ "$guess" -ne "$count" ]
do
    echo "Guess the number of files:"
    read guess

    if [ "$guess" -lt "$count" ]; then
        echo "Too low!"
    elif [ "$guess" -gt "$count" ]; then
        echo "Too high!"
    else
        echo "Congratulations! Correct guess!"
    fi
done
