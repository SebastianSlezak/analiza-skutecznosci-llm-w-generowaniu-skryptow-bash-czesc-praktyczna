#!/bin/bash

numbers=()

for file in "$@"; do
    if [ -f "$file" ]; then
        while IFS= read -r line; do
            numbers+=("$line")
        done < "$file"
    else
        echo "File $file does not exist." >&2
    fi
done

if [ ${#numbers[@]} -eq 0 ]; then
    exit 5
else
    printf "%s\n" "${numbers[@]}" | sort -n -u
    exit 0
fi
