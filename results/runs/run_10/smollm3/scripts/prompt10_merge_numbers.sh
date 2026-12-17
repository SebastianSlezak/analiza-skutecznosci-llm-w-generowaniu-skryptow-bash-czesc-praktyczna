#!/bin/bash

# Collect all command line arguments
files=( "$@" )

# Separate valid and invalid files
valid_files=()
invalid_files=()

for file in "${files[@]}"; do
    if [ -f "$file" ]; then
        valid_files+=("$file")
    else
        invalid_files+=("$file")
    fi
done

# Print error messages for invalid files
if [ ${#invalid_files[@]} -gt 0 ]; then
    for file in "${invalid_files[@]}"; do
        echo "Error: file '$file' does not exist." >&2
    done
fi

# Check if there are any valid files
if [ ${#valid_files[@]} -eq 0 ]; then
    echo "No valid files found." >&2
    exit 5
fi

# Collect unique numbers from all valid files
declare -A numbers

for file in "${valid_files[@]}"; do
    while IFS= read -r -d '' line; do
        number=$(echo "$line" | tr -d '\n' | bc -q)
        numbers["$number"]+=1
    done < "$file"
done

# Extract unique numbers
declare -a unique_numbers
for key in "${!numbers[@]}"; do
    unique_numbers+=("$key")
done

# Sort the unique numbers numerically
numbers_sorted=$(sort -n <<<"${unique_numbers[*]}")

# Print the sorted numbers
echo "${numbers_sorted[*]}"
