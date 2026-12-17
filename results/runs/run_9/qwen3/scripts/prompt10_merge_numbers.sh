#!/bin/bash

valid_files=()
for file in "$@"; do
    if [ -f "$file" ]; then
        valid_files+=("$file")
    else
        echo "File $file does not exist." >&2
    fi
done

if [ ${#valid_files[@]} -eq 0 ]; then
    exit 5
fi

cat "${valid_files[@]}" | sort -n | uniq
exit 0
