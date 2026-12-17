#!/bin/bash

# Create a temporary file to hold all numbers
tempfile=$(mktemp)

# Flag to track if any valid file was processed
processed=0

# Process each file provided as an argument
for file in "$@"; do
    if [ -f "$file" ]; then
        processed=1
        # Append all lines from the file to the temporary file
        cat "$file" >> "$tempfile"
    else
        echo "File $file does not exist." >&2
    fi
done

# Check if any valid file was processed
if [ $processed -eq 0 ]; then
    exit 5
fi

# Sort the numbers numerically and remove duplicates
sort -n -u "$tempfile"
