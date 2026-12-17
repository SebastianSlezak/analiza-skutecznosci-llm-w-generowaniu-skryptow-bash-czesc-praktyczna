#!/bin/bash

# Check if the correct number of arguments is provided
if [ "$#" -ne 2 ]; then
    echo "Usage: $0 source destination"
    exit 1
fi

# Create the backup directory in the destination with a suffix
backup_dir="$2/backup_$(date +%Y%m%d)"
if [ -d "$backup_dir" ]; then
    backup_dir="${backup_dir}_1"
fi
mkdir -p "$backup_dir"

# Copy all regular files from source to destination
find "$1" -type f -exec cp {} "$backup_dir" \;

# Count the number of copied files
count=$(find "$1" -type f -exec printf "X" {} \; | wc -l)
echo "$count"
