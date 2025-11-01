#!/usr/bin/env bash
# File: guessinggame.sh

# Function: Calculates the number of items (files/folders) in the current directory
function count_files {
  # 'ls -1' lists one item per line; 'wc -l' counts the lines.
  local count=$(ls -1 | wc -l)
  echo $count
}

# Main function containing the game logic
function guessing_game {
  local correct_answer=$(count_files)
  local user_guess=-1 # Initialize to ensure the loop runs at least once

  echo "-------------------------------------"
  echo "👋 Welcome to the File Guessing Game!"
  echo "Can you guess how many items are in this directory?"
  echo "-------------------------------------"

  # Loop: Continues until the user_guess matches the correct_answer
  while [[ $user_guess -ne $correct_answer ]]
  do
    # Prompt the user for a guess
    read -p "🤔 Enter your guess: " user_guess

    # Conditional (If) Statements: Check the guess
    if [[ $user_guess =~ ^[0-9]+$ ]] # Checks if input is a whole number
    then
      if [[ $user_guess -lt $correct_answer ]]
      then
        echo "⬇️ Too low! Try again."
      elif [[ $user_guess -gt $correct_answer ]]
      then
        echo "⬆️ Too high! Try again."
      else
        # Correct guess - loop will terminate
        echo ""
        echo "🎉 **CONGRATULATIONS!** That is the correct number: $correct_answer"
      fi
    else
      # Handles non-numeric input
      echo "❌ Invalid input. Please enter a whole number."
    fi
  done
}

# Execute the game function
guessing_game