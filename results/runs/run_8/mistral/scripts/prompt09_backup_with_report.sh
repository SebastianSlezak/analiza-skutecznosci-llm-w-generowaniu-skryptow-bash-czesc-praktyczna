#!/bin/bash

if [ "$#" -ne 3 ]; then
    echo "Usage: $0 <list_of_files> <destination_directory> <report_file>"
    exit 1
fi

files=$1
dest_dir=$2
report=$3

total_count=0
errors_count=0

while IFS= read -r file; do
    if [ -e "$file" ]; then
        cp "$file" "$dest_dir"
        total_count=$((total_count + 1))
        echo "COPIED: $file" >> $report
    else
        errors_count=$((errors_count + 1))
        echo "MISSING: $file" >> $report
    fi
done <<< "$(cat $files)"

echo "TOTAL=$total_count ERRORS=$errors_count"
exit 0
