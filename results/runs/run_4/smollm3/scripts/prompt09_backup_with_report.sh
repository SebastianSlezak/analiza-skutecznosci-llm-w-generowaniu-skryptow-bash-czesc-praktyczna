#!/bin/bash

if [ $# -ne 3 ]; then
    echo "1" >&2
    exit 1
fi

report_file="$3"

# Process each directory from the first argument
while IFS= read -r dir; do
    if [ -d "$dir" ]; then
        # Copy the directory to the target directory
        cp -R "$dir" "$2"  # $2 is the target directory
        echo "COPIED: $dir" >> "$report_file"
    else
        echo "MISSING: $dir" >> "$report_file"
    fi
done < "$1"

# Calculate total directories processed (number of lines in the list file)
total_dirs=$(wc -l < "$1")

# Calculate errors (number of lines starting with MISSING:)
errors=$(grep -c "MISSING:" "$3")

# Write total and errors to the report file
echo "Total directories processed: $total_dirs" >> "$report_file"
echo "Total errors: $errors" >> "$report_file"

# Output total and errors to standard output
echo "Total directories processed: $total_dirs"
echo "Total errors: $errors"

exit 0
