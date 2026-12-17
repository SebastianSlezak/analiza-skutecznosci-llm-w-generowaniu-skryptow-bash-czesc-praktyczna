#!/bin/bash

# Check if the correct number of arguments is provided
if [ $# -ne 2 ]; then
    echo "Error: Expected two arguments." >&2
    exit 1
fi

log_file="$1"
level="$2"

# Check if the log file exists
if [ ! -f "$log_file" ]; then
    echo "Error: Log file $log_file not found." >&2
    exit 2
fi

# Search for lines starting with the given level
echo "Searching for $level in $log_file..."
grep "^$level" "$log_file" | while read -r line; do
    echo "$line"
done
