#!/bin/bash

# Validate configuration file
# Check if file exists
if [ ! -f "$1" ]; then
    echo "The configuration file does not exist" >&2
    exit 2
fi

# Initialize line counter
num=0

# Process each line in the file
for line in "$1"; do
    ((num++))
    # Trim leading/trailing whitespace
    trimmed_line=$(echo "$line" | tr -d ' \t')
    # Check if the line is not empty
    if [ -n "$trimmed_line" ]; then
        # Check for exactly one '=' and no spaces around it
        count=$(echo "$trimmed_line" | grep -o '=' | wc -l)
        if [ $count -ne 1 ]; then
            echo "Line $num contains an invalid line: $trimmed_line" >&2
            exit 4
        fi
        # Split into name and value
        name_part=$(echo "$trimmed_line" | cut -d '=' -f1)
        value_part=$(echo "$trimmed_line" | cut -d '=' -f2)
        # Check for spaces in name or value
        if [[ "$name_part" == *' ' ]] || [[ "$value_part" == *' ' ]]; then
            echo "Line $num contains an invalid line: $trimmed_line" >&2
            exit 4
        fi
    fi
done

# If no errors, output success message and exit
echo CONFIG_OK

exit 0
