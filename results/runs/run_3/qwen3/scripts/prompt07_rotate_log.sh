#!/bin/bash

# Check if exactly two arguments are provided
if [ "$#" -ne 2 ]; then
    echo "Usage: $0 <file> <max_size>"
    exit 1
fi

# Assign arguments to variables
file="$1"
max_size="$2"

# Check if the file exists
if [ ! -f "$file" ]; then
    echo "OK"
    exit 0
fi

# Get the file size in bytes
size=$(stat -c "%s" "$file")

# Compare size with max_size
if [ "$size" -gt "$max_size" ]; then
    # Generate a timestamp for the backup file
    timestamp=$(date +"%Y%m%d_%H%M%S")
    
    # Create backup with timestamp
    backup_file="${file}.${timestamp}"
    cp "$file" "$backup_file"
    
    # Truncate the original file to zero bytes
    > "$file"
fi

# Output "OK" in all cases
echo "OK"
