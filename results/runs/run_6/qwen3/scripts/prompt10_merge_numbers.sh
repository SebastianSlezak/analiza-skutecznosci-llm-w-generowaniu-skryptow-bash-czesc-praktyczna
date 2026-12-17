#!/bin/bash

numbers=()
errors=()

for file in "$@"; do
    if [ -f "$file" ]; then
        while IFS= read -r line; do
            numbers+=("$line")
        done < "$file"
    else
        echo "Plik $file nie istnieje." >&2
    fi
done

if [ ${#numbers[@]} -eq 0 ]; then
    exit 5
fi

tmpfile=$(mktemp)
for num in "${numbers[@]}"; do
    echo "$num" >> "$tmpfile"
done

sort -n "$tmpfile" | uniq
