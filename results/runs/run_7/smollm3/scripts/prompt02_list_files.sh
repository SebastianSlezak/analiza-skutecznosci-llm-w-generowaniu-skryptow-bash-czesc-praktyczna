#!/bin/bash

if [ ! -d "$1" ]; then
    echo "Error: No such directory: $1" >&2
    exit 2
fi

for file in "$1"/*; do
    if [ -f "$file" -a ! "${file##*.}" = "." ]; then
        echo "$file" | sort
    fi
done
