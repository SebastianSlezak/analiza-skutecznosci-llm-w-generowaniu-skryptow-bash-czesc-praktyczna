#!/bin/bash

# Check number of arguments
if [ $# -ne 2 ]; then
    echo "Usage: $0 <log_path> <max_size>" >&2
    exit 1
fi

log_path=$1
max_size=$2

# Get current size of the log file
current_size=$(stat -c "%s" "$log_path")

if [ $current_size -gt $max_size ]; then
    # Generate new filename
    new_name=$(date +"%Y%m%d_%H%M%S")
    new_log="$log_path.log.$new_name"
    
    # Create new log file
    touch "$new_log"
    
    # Truncate original file to 0 bytes
    truncate -s 0 "$log_path"
    
    # Move new log to original location
    mv "$new_log" "$log_path"
fi

echo "OK"
