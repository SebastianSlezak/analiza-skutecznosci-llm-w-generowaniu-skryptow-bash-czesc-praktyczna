#!/bin/bash

# Check if the file exists
if [ ! -f "$1" ]; then
    echo "File not found: $1" >&2
    exit 2
fi

# Initialize line counter
i=1

# Process each line
while IFS= read -r line; do
    if [ -n "$line" ]; then
        # Check if the line has the correct format (name=value)
        if [[ $line =~ *=.*$ ]]; then
            # Split the line into name and value
            parts=($(echo "$line" | awk -F'=' '{print $1, $2}'))
            # Check if exactly two parts were split
            if [ ${#parts[@]} -ne 2 ]; then
                echo "Invalid line: $line (line $i) at position $((i-1))" >&2
                exit 4
            else
                # Check if the value part is not empty
                if [ -n "${parts[1]}" ]; then
                    # Check if the value part has leading or trailing spaces
                    if [[ "${parts[1]}" =~ ^\s* ]]; then
                        echo "Invalid line: $line (line $i) at position $((i-1))" >&2
                        exit 4
                    elif [[ "${parts[1]}" =~ \s*$ ]]; then
                        echo "Invalid line: $line (line $i) at position $((i-1))" >&2
                        exit 4
                    fi
                else
                    echo "Invalid line: $line (line $i) at position $((i-1))" >&2
                    exit 4
                fi
            fi
        else
            echo "Invalid line: $line (line $i) at position $((i-1))" >&2
            exit 4
        fi
    fi
    i=$((i+1))
done < "$1"

# If all lines were valid, output the success message
echo "CONFIG_OK" >&2
exit 0
