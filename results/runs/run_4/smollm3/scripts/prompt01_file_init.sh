#!/bin/bash

# Check if the correct number of arguments is provided
if [ $# -ne 1 ]; then
    echo "Error: No argument provided."
    exit 1
fi

file_path=$1

# Check if the file exists
if [ ! -f "$file_path" ]; then
    # File does not exist, create it and add INIT
    touch "$file_path"
    echo "INIT" >> "$file_path"
else
    # File exists, append UPDATED
    echo "UPDATED" >> "$file_path"
fi

# Count the number of lines
line_count=$(wc -l < "$file_path")
echo "$line_count"

# Exit with 0
exit 0
