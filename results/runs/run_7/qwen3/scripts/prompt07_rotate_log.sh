#!/bin/bash

# Check if exactly two arguments are provided
if [ "$#" -ne 2 ]; then
    echo "Error: Exactly two arguments are required."
    exit 1
fi

# Assign arguments to variables
LOG_FILE="$1"
MAX_SIZE="$2"

# Initialize file size to zero
file_size=0

# Check if the file exists and get its size
if [ -f "$LOG_FILE" ]; then
    file_size=$(stat -c "%s" "$LOG_FILE")
fi

# Check if the file size exceeds the maximum allowed
if [ "$file_size" -gt "$MAX_SIZE" ]; then
    # Generate a timestamp for the backup filename
    timestamp=$(date +"%Y%m%d_%H%M%S")
    
    # Create a backup of the file
    backup_file="${LOG_FILE}.${timestamp}"
    cp "$LOG_FILE" "$backup_file"
    
    # Truncate the original file
    > "$LOG_FILE"
    
    echo "OK"
else
    echo "OK"
fi
