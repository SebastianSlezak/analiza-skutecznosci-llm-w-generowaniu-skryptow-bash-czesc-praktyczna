#!/bin/bash

# Validate configuration file format
# Takes one argument: path to configuration file
# Checks that each non-empty line is of the form NAME=VALUE with no spaces around =
# If any line is invalid, print line number and content to stderr and exit 4
# If file does not exist, print message and exit 2
# If all lines are valid, print CONFIG_OK and exit 0

if [ ! -f "$1" ]; then
    echo "Configuration file not found" >&2
    exit 2
fi

i=0
while IFS= read -r line; do
    ((i++))
    if [ -n "$line" ]; then
        if ! [[ "$line" =~ ^[^=]+=([^=]+)$ ]]; then
            echo "Line $((i)) is invalid: $line" >&2
            exit 4
        fi
    fi
done < "$1"

echo CONFIG_OK

exit 0
