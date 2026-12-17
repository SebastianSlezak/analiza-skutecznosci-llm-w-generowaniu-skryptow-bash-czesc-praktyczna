#!/bin/bash

# Check if a filename was provided as an argument
if [ -z "$1" ]; then
    echo "Usage: $0 <filename>" >&2
    exit 1
fi

# Check if the file exists and is a regular file
if [ ! -f "$1" ]; then
    echo "Error: File '$1' does not exist or is not a regular file." >&2
    exit 2
fi

# Initialize line number counter
line_number=0

# Read each line from the file
while IFS= read -r line; do
    line_number=$((line_number + 1))

    # Skip empty lines
    if [[ -z "$line" ]]; then
        continue
    fi

    # Validate the line format: no spaces, exactly one '='
    if ! [[ "$line" =~ ^[^ ]+=[^ ]+$ ]]; then
        echo "Line $line_number: $line" >&2
        exit 4
    fi
done < "$1"

# If all lines are valid
echo "CONFIG_OK"
exit 0
