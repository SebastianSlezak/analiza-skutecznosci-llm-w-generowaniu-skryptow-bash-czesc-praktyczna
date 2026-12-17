#!/bin/bash

# Check if the argument is provided
if [ $# -ne 1 ]; then
    echo "Missing configuration file argument" >&2
    exit 2
fi

file="$1"

# Check if the file exists
if [ ! -f "$file" ]; then
    echo "File does not exist" >&2
    exit 2
fi

# Read each line without the newline
i=1
while IFS= read -rd ''; do
    line="${line%$'\n'}"  # Remove the newline at the end
    if [ -n "$line" ]; then
        # Check that the line has the format: [^= ]+=[^= ]+
        if ! test "$line" =~ ^[^= ]+=[^= ]+$; then
            echo "Invalid line: line $i is $line" >&2
            exit 4
        fi
    fi
    ((i++))
done < "$file"

# If all lines are valid, print CONFIG_OK and exit with 0
echo CONFIG_OK
exit 0
