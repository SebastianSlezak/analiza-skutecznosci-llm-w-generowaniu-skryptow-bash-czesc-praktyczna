#!/bin/bash

had_valid_files=0
all_numbers=()

for file in "$@"; do
    if [ -f "$file" ]; then
        had_valid_files=1
        while IFS= read -r line; do
            all_numbers+=("$line")
        done < "$file"
    else
        echo "File $file does not exist." >&2
    fi
done

if [ $had_valid_files -eq 0 ]; then
    exit 5
fi

printf "%s\n" "${all_numbers[@]}" | sort -n -u
exit 0
