#!/bin/bash

# Define the temporary file for collecting numbers
numbers.tmp=numbers.tmp

# Initialize counter for valid files
c=0

# Process each argument (file path)
for file in "$@"; do
    if [ -f "$file" ]; then
        # File exists, append to numbers.tmp
        c=$((c+1))
        cat "$file" >> "$numbers.tmp"
    else
        # File does not exist, print error to stderr
        echo "Error: $file does not exist" >&2
    fi
done

# Check if any valid files were processed
if [ $c -eq 0 ]; then
    # If no valid files, exit with status 5
    exit 5
fi

# Sort and deduplicate numbers
sort -n "$numbers.tmp" | uniq -u | while read -r line; do echo "$line"; done
