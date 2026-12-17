#!/bin/bash

# Check if two arguments are provided
if [ $# -ne 2 ]; then
    echo "Error: Expected two arguments." >&2
    exit 1
fi

directory="$1"
extension="$2"

# Check if the directory exists
if [ ! -d "$directory" ]; then
    echo "Error: Directory $directory does not exist." >&2
    exit 2
fi

# Initialize total size
total=0

# Iterate over all files in the directory
for file in "$directory"/*; do
    # Check if the file is a regular file and has the correct extension
    if [ -f "$file" ] && [ "${file##*.}" = "$extension" ]; then
        # Add the size of the file to the total
        total=$((total + $(stat -c %s "$file")))
    fi
done

# Output the total size
echo "$total bytes"

exit 0
