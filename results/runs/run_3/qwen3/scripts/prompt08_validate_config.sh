#!/bin/bash

file="$1"

# Check if the file exists
if [ ! -f "$file" ]; then
    exit 2
fi

# Initialize line counter
i=0

# Process each line of the file
while IFS= read -r line; do
    ((i++))
    if [[ -z "$line" ]]; then
        continue
    fi
    # Check if the line matches the required pattern
    if [[ ! $line =~ ^[a-zA-Z_][a-zA-Z0-9_]*=[^ ]+$ ]]; then
        echo "Line $i: $line" >&2
        exit 4
    fi
done < "$file"

# All lines are valid
echo "CONFIG_OK"
exit 0
