#!/bin/bash

# Check for a filename argument
if [ -z "$1" ]; then
    echo "Usage: $0 <filename>"
    exit 1
fi

filename="$1"

# Validate that the file exists and is readable
if [ ! -f "$filename" ]; then
    echo "Error: File '$filename' not found."
    exit 1
fi

# Initialize error flag
error=0

# Read each line from the file
while IFS= read -r line; do
    # Use regex to check for exactly one '=' with no spaces before or after
    if ! [[ "$line" =~ ^[^ ]*=[^ ]*$ ]]; then
        echo "Invalid line: '$line'"
        error=1
        break
    fi
done < "$filename"

# Output the result
if [ "$error" -eq 1 ]; then
    echo "Validation failed: Invalid line found."
    exit 1
else
    echo "All lines are valid."
    exit 0
fi
