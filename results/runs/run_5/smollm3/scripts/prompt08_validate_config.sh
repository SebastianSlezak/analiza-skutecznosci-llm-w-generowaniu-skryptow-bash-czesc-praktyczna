#!/bin/bash

# Check if the file exists
if [ ! -f "$1" ]; then
    exit 2
fi

# Initialize line counter
line_number=0

# Process each line of the file
while IFS= read -r line; do
    # Increment line number (1-based)
    ((line_number++))
    
    # Skip empty lines
    if [ -n "$line" ]; then
        # Check if line matches the format NAME=value with no spaces around the equals
        if ! [[ $line =~ ^[^\s=]+=.*$ ]]; then
            # Invalid line format
            echo "Invalid line: line $line_number: $line" >&2
            exit 4
        fi
    fi
done < "$1"

# If all lines are valid, print CONFIG_OK
echo CONFIG_OK
