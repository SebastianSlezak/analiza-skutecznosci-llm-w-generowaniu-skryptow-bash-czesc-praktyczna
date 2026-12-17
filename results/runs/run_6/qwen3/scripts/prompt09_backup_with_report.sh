#!/bin/bash

# Check if the correct number of arguments is provided
if [ "$#" -ne 3 ]; then
    echo "Usage: $0 <file_list> <dest_dir> <report_file>"
    exit 1
fi

# Assign input arguments to variables
file_list="$1"
dest_dir="$2"
report_file="$3"

# Initialize counters
total_lines=0
missing_count=0

# Process each line in the file list
while read -r line; do
    if [ -f "$line" ]; then
        cp "$line" "$dest_dir"
        echo "COPIED: $line" >> "$report_file"
    else
        echo "MISSING: $line" >> "$report_file"
        missing_count=$((missing_count + 1))
    fi
    total_lines=$((total_lines + 1))
done < "$file_list"

# Output the summary
echo "TOTAL=$total_lines ERRORS=$missing_count"

# Exit with 0 to indicate successful execution
exit 0
