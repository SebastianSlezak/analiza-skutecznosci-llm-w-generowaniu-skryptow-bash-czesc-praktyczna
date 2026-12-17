#!/bin/bash

# Check the number of arguments
if [ $# -ne 3 ]; then
    echo "Usage: $0 <file_list> <destination> <report>"
    exit 1
fi

# Read the list of files
while IFS= read -r file; do
    # Check if the file exists
    if [ ! -e "$file" ]; then
        echo "MISSING: $file" >> "$3"
    else
        echo "COPIED: $file" >> "$3"
        # Copy the file to the destination directory
        cp "$file" "$2"/
    fi
done < "$1"

# Calculate the total number of processed files and errors
total=$(wc -l < "$3")
errors=$(grep -c 'MISSING:' "$3")

# Output the results
echo "TOTAL=$total ERRORS=$errors"

exit 0
