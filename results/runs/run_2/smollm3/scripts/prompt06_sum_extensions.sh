#!/bin/bash

# Check if the correct number of arguments is provided
if [ $# -ne 2 ]; then
    echo "Error: Wrong number of arguments. Usage: $0 directory extension" >&2
    exit 2
fi

# Assign variables
directory="$1"
extension="$2"

# Check if the directory exists
if [ ! -d "$directory" ]; then
    echo "Error: Directory does not exist" >&2
    exit 2
fi

# Calculate total size
total_size=0

# Find all files with the given extension in the directory
# Using -maxdepth 1 to avoid subdirectories
find "$directory" -maxdepth 1 -type f -name "*$extension" | \
    xargs du -b | \
    awk '{ total_size += $1 }'

# Print the total size
echo "$total_size"
