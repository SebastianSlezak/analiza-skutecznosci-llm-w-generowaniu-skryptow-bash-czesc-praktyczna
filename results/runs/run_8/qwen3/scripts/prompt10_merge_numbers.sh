#!/bin/bash

numbers=()

for file in "$@"; do
    if [ -e "$file" ]; then
        while IFS= read -r line; do
            numbers+=("$line")
        done < "$file"
    else
        echo "File not found: $file" 1>&2
    fi
done

if [ ${#numbers[@]} -eq 0 ]; then
    exit 5
fi

sorted_unique=($(printf "%s\n" "${numbers[@]}" | sort -n | uniq))

for num in "${sorted_unique[@]}"; do
    echo "$num"
done
