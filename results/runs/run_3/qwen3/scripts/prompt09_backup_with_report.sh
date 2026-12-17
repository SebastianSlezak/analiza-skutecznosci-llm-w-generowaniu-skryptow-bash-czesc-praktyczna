#!/bin/bash

if [ "$#" -ne 3 ]; then
    echo "Usage: $0 <list_file> <dest_dir> <report_file>"
    exit 1
fi

list_file="$1"
dest_dir="$2"
report_file="$3"

while IFS= read -r line; do
    trimmed_line=$(echo "$line" | xargs)
    if [ -f "$trimmed_line" ]; then
        cp "$trimmed_line" "$dest_dir"
        echo "COPIED: $trimmed_line" >> "$report_file"
    else
        echo "MISSING: $trimmed_line" >> "$report_file"
    fi
done < "$list_file"
