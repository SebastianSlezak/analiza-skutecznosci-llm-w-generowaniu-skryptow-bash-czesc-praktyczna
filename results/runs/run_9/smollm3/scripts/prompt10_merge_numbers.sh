#!/bin/bash

# List of files to process
files=("$@")

# Array to hold the numbers
numbers=()

# Process each file
for file in "${files[@]}"; do
    if [ ! -f "$file" ]; then
        echo "Error: $file does not exist." >&2
        exit 1
    fi

    while IFS= read -r line; do
        if [ -n "$line" ]; then
            # Remove leading and trailing whitespace
            number=$(echo "$line" | tr -d '[:space:]')
            numbers+=("$number")
        fi
    done < "$file"
done

# Sort numerically
numbers=($(sort -n <<<"${numbers[*]}"))

# Deduplicate
numbers=($(uniq <<<"${numbers[*]}"))

# Print each number on a separate line
printf '%s\n' "${numbers[@]}"
