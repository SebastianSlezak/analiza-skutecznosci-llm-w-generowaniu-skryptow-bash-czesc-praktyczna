#!/bin/bash

# Check if the first argument is a directory
if [ ! -d "$1" ]; then
    echo "Error: directory does not exist" >&2
    exit 2
fi

# Extract the extension from the second argument
ext=$2

# Initialize total size
total=0

# Use find to get the size of each file with the specified extension
while IFS= read -r size; do
    total=$((total + size))
done < <(find "$1" -type f -name "*$ext" -printf "%s\n")

# Output the total size
echo "$total"
