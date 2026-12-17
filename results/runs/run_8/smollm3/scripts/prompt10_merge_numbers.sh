#!/bin/bash

# Check if any of the files exist
existing_files=()
for file in "$@"; do
  if [ -f "$file" ]; then
    existing_files+=("$file")
  else
    echo "Error: File '$file' does not exist." >&2
  fi
done

if [ ${#existing_files[@]} -eq 0 ]; then
  exit 5
fi

# Collect all numbers from the existing files
numbers=()
for file in "${existing_files[@]}"; do
  while IFS= read -r line; do
    num=$(echo "$line" | grep -o '^[+-]?\d+$')
    if [[ -n "$num" ]]; then
      numbers+=("$num")
    fi
  done < "$file"
done

# Sort and remove duplicates
numbers=($(sort <<< "${numbers[*]}"))

unique_numbers=()
prev=""
for num in "${numbers[@]}"; do
  if [ -z "$prev" ] || [ "$num" != "$prev" ]; then
    unique_numbers+=("$num")
  fi
  prev="$num"
done

# Print each number
for num in "${unique_numbers[@]}"; do
  echo "$num"
done
