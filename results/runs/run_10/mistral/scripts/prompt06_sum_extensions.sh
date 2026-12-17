#!/bin/bash

function sum_extensions() {
    local dir="$1"
    local ext="$2"
    local total=0

    if [ ! -d "$dir" ]; then
        echo "Error: Directory $dir does not exist." >&2
        exit 2
    fi

    find "$dir" -type f -iname "*$ext" -exec du -cb {} \; | awk '{sum += $1; } END {print sum}'
}

if [ "$#" -ne 2 ]; then
    echo "Usage: $0 <directory> <extension>"
    exit 1
fi

result=$(sum_extensions "$1" "$2")
echo "Total size of files with extension '$2' in directory '$1': $result"
