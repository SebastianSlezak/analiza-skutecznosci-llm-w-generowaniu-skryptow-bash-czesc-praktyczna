#!/bin/bash

# Check if exactly one argument is provided
if [ $# -ne 1 ]; then
    echo "Usage: $0 <file_path>"
    exit 1
fi

file="$1"

# Check if the file exists
if [ ! -f "$file" ]; then
    # Create the file and write the INIT line
    touch "$file"
    echo INIT > "$file"
else
    # Append the UPDATED line
    echo UPDATED >> "$file"
fi

# Count the total number of lines in the file
line_count=$(wc -l < "$file")
echo "$line_count"

# Exit with 0 on successful execution
exit 0
