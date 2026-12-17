#!/bin/bash

# Function to validate a line format
validate_line() {
    local line="$1"
    if [[ $line =~ ^[A-Za-z0-9_]+=[A-Za-z0-9_\-\.\,\(\)\s]+$ ]]; then
        echo "$line"
    else
        echo "Error: Line $LINENO with content: $line" >&2
        exit 4
    fi
}

# Check if the file exists
if [ ! -f "$1" ]; then
    echo "Error: File not found: $1" >&2
    exit 2
fi

# Loop through the file and validate each line
while IFS='=' read -r name value; do
    validate_line "$name$value"
done < "$1"

echo "CONFIG_OK"
exit 0
