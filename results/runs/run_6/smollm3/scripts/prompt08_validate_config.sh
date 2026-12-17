#!/bin/bash

# Check if the correct number of arguments is provided
if [[ $# -ne 1 ]]; then
    echo "Usage: $0 <filename>" >&2
    exit 1
fi

filename="$1"

# Check if the file exists
if [[ ! -f "$filename" ]]; then
    echo "File not found: $filename" >&2
    exit 1
fi

for line in $(cat "$filename"); do
    if [[ -z "$line" ]]; then
        continue
    fi
    if ! [[ "$line" =~ ^[^[:space:]]+=[^[:space:]]+$ ]]; then
        echo "$line" >&2
        exit 4
    fi
done

echo "Configuration OK" >&2
exit 0
