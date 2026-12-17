#!/bin/bash

# Check each file for existence
valid_files=()
for file in "$@"; do
    if [ -r "$file" ]; then
        valid_files+=("$file")
    else
        echo "Error: File '$file' does not exist" >&2
    fi
done

if [ ${#valid_files[@]} -eq 0 ]; then
    exit 5
fi

# Merge the numbers
tempfile=$(mktemp)
for file in "${valid_files[@]}"; do
    while IFS= read -r line; do
        number=$(echo "$line" | grep -o "[+-]?[0-9]+" | head -n1)
        echo "$number" >> "$tempfile"
    done < "$file"
done

# Sort and remove duplicates
sort -u "$tempfile" | while IFS= read -r line; do
    echo "$line"
done
