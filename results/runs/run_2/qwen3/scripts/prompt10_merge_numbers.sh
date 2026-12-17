#!/bin/bash

tempfile=$(mktemp)
processed=0

for file in "$@"; do
    if [ -f "$file" ]; then
        processed=1
        cat "$file" >> "$tempfile"
    else
        echo "Error: File $file does not exist." >&2
    fi
done

if [ $processed -eq 0 ]; then
    exit 5
fi

sort -n "$tempfile" | uniq

rm -f "$tempfile"
exit 0
