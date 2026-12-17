#!/bin/bash

# Create a temporary file to collect all numbers
tmpfile=$(mktemp)

# Flag to track if any valid file was processed
has_valid_files=false

# Process each input file
for file in "$@"; do
    if [ -f "$file" ]; then
        # Append all lines from the valid file to the temporary file
        cat "$file" >> "$tmpfile"
        has_valid_files=true
    else
        # Output an error for invalid files
        echo "Error: File $file does not exist." >&2
    fi
done

# Clean up if no valid files were processed
if ! $has_valid_files; then
    rm -f "$tmpfile"
    exit 5
fi

# Sort the numbers numerically, remove duplicates, and print the result
sort -n -u "$tmpfile"
