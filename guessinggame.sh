#!/bin/bash
# guessinggame.sh
# Asks the user to guess how many files are in the current directory.

# Print the number of files in the current directory
count_files() {
    ls -1 | wc -l | tr -d ' '
}

# Succeed only if the argument is a non-negative whole number
is_number() {
    [[ "$1" =~ ^[0-9]+$ ]]
}

actual=$(count_files)

echo "Welcome to the Guessing Game!"
echo "How many files are in the current directory?"
echo -n "Enter your guess: "

while true
do
    read guess || exit 1
    if ! is_number "$guess"
    then
        echo -n "Please enter a whole number: "
        continue
    fi
    guess=$((10#$guess))
    if [[ $guess -lt $actual ]]
    then
        echo -n "Too low! Try again: "
    elif [[ $guess -gt $actual ]]
    then
        echo -n "Too high! Try again: "
    else
        echo "Congratulations! You guessed right: there are $actual files."
        break
    fi
done
