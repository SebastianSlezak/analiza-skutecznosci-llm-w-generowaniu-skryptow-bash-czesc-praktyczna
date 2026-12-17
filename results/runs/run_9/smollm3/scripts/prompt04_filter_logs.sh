#!/bin/bash

# Check if the correct number of arguments is provided
if [ $# -ne 2 ]; then
    echo "Missing or extra argument(s)" >&2
    exit 1
fi

# Assign variables
log_file="$1"
log_level="$2"

# Check if the file exists
if [ ! -f "$log_file" ]; then
    echo "File '$log_file' does not exist" >&2
    exit 2
fi

# Regular expression pattern to match lines starting with the specified log level
regex_pattern="^([${log_level}]):\s+"

# Process each line of the file
while IFS= read -r line; do
    # Check if the line matches the regex pattern
    if [[ $line =~ $regex_pattern ]]; then
        echo "$line"
    fi
done < "$log_file"
