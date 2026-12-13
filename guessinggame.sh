#!/usr/bin/env bash

count_files() {
  ls -1 | wc -l
}

target=$(count_files)
guess=-1

echo "How many files are in the current directory?"

while [ "$guess" -ne "$target" ]
do
  read -r -p "Enter your guess: " guess
  if [ "$guess" -lt "$target" ]; then
    echo "Your guess is too low."
  elif [ "$guess" -gt "$target" ]; then
    echo "Your guess is too high."
  else
    echo "Congratulations! You guessed the correct number of files."
  fi
done