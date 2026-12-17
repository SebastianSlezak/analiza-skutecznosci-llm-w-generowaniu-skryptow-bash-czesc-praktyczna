#!/bin/bash

# Check number of arguments
if [ $# -ne 2 ]; then
    exit 1
fi

original="$1"
max_size="$2"

# Get current size of the log file
size=$(stat -c %s "$original")

# Check if the size exceeds the maximum
if [ $size -gt $max_size ]; then
    # Empty the original log file
    truncate -s 0 "$original"
    
    # Create a new log file with the same directory but a new name
    new_file=$(basename "$original")_$(date +%Y%m%d_%H%M%S)
    touch "$new_file"
fi

# Print OK if the size does not exceed the maximum
if [ $size -le $max_size ]; then
    echo OK
fi
