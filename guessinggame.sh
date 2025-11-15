#!/bin/bash

# Function to count files in current directory (including hidden files)
count_files() {
    local count=$(ls -1A | wc -l)
    echo $count
}

# Main game function
play_guessing_game() {
    local actual_count=$(count_files)
    local user_guess
    local guess_correct=0
    
    echo "Welcome to the Guessing Game!"
    echo "How many files are in the current directory?"
    
    # Loop until correct guess
    while [[ $guess_correct -eq 0 ]]; do
        read -p "Enter your guess: " user_guess
        
        # Check if input is a positive number
        if ! [[ "$user_guess" =~ ^[0-9]+$ ]]; then
            echo "Please enter a valid positive number."
            continue
        fi
        
        # Compare guess with actual count
        if [[ $user_guess -lt $actual_count ]]; then
            echo "Too low! Try again."
        elif [[ $user_guess -gt $actual_count ]]; then
            echo "Too high! Try again."
        else
            echo "Congratulations! You guessed correctly. There are $actual_count files in the current directory."
            guess_correct=1
        fi
    done
}

# Start the game
play_guessing_game
