#!/bin/bash

# Input file (list of file paths)
input_file="$1"

# Destination directory
dest_dir="$2"

# Report file
report_file="$3"

# Initialize counters
total=0
errors=0

# Truncate the report file
> "$report_file"

# Process each line from the input file
while IFS= read -r line; do
    total=$((total + 1))

    if [ -f "$line" ]; then
        cp "$line" "$dest_dir/$(basename "$line")"
        if [ $? -eq 0 ]; then
            echo "COPIED: $line" >> "$report_file"
        fi
    else
        echo "MISSING: $line" >> "$report_file"
        errors=$((errors + 1))
    fi
done < "$input_file"

# Write the summary line to the report file
echo "TOTAL=$total ERRORS=$errors" >> "$report_file"
