#!/bin/bash

# Function to clean and validate input strings
clean_input() {
    echo "$1" | tr -cd '[:digit:]' | bc
}

# Validate input files
valid_files=0
invalid_files=()
for file in "$@"; do
    if [ -f "$file" ]; then
        valid_files=1
    else
        invalid_files+=("$file")
    fi
done

# Print error messages for invalid files
if [ $valid_files -eq 0 ]; then
    for file in "${invalid_files[@]}"; do
        echo "Error: File '$file' does not exist." >&2
    done
    exit 5
fi

# Initialize hash table
declare -A hash_table

# Process each input file
for file in "$@"; do
    if [ -f "$file" ]; then
        while IFS= read -r -d ''; do
            # Clean and validate input string
            number=$(clean_input "$REPLY")
            # Add to hash table if not already present
            if [ -z "${hash_table[$number]}" ]; then
                hash_table[$number]=1
            fi
        done < "$file"
    fi
done

# Sort and print the numbers
sorted_numbers=($(sort <<< "${!hash_table[@]}"))
for number in "${sorted_numbers[@]}"; do
    echo "$number"
done
