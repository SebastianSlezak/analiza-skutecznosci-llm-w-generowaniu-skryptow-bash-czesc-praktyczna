#!/bin/bash

numbers=()

for file in "$@"
do
    if [ -f "$file" ]; then
        for line in $(cat "$file"); do
            if [[ $line =~ ^[0-9]+$ ]]; then
                numbers+=("$line")
            fi
        done
    else
        echo "Error: $file not found" >&2
        continue
    fi
done

uniquenums=($(printf '%s\n' "${numbers[@]}" | sort -u))
echo "${uniquenums[@]}" | sort -n

if [ ${#uniquenums[@]} -eq 0 ]; then
    echo "Error: No valid numbers found in any file" >&2
    exit 5
else
    exit 0
fi
