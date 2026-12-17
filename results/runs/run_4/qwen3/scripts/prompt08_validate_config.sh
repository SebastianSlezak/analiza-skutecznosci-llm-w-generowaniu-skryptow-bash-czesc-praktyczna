#!/bin/bash

# Read each line from standard input
while IFS= read -r line || [[ -n $line ]]; do
    # Skip empty lines
    if [[ -z $line ]]; then
        continue
    fi

    # Validate line format: NAME=value (no spaces, no special characters)
    if ! [[ $line =~ ^([^=]+)=([^=]+)$ ]]; then
        echo "Invalid line: $line" >&2
        exit 1
    fi
done

# All lines are valid
exit 0
