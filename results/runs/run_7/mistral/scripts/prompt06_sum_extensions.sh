#!/bin/bash

if [ $# -ne 2 ]; then
    echo "Usage: $0 <directory> <extension>" >&2
    exit 2
fi

dir="$1"
ext="${2%.*}"

if [ ! -d "$dir" ]; then
    echo "Error: Directory '$dir' does not exist." >&2
    exit 2
fi

total=0

find "$dir" -type f -iname "*.$ext" | while read file; do
    size=$(stat -c%s "$file")
    total=$((total + size))
done

echo "Total size of files with extension '$ext' in '$dir': $total bytes"
