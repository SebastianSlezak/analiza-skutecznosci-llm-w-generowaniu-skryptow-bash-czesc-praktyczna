#!/bin/bash

# Check if exactly one argument is provided
if [ $# -ne 1 ]; then
    echo "Usage: $0 <file_path>"
    exit 1
fi

file_path="$1"

# Check if the file exists
if [ ! -f "$file_path" ]; then
    # Create the file and add "INIT" as the first line
    touch "$file_path"
    echo INIT > "$file_path"
else
    # Append "UPDATED" to the file
    echo UPDATED >> "$file_path"
fi

# Count the number of lines in the file
num_lines=$(wc -l < "$file_path")
echo "$num_lines"

exit 0
