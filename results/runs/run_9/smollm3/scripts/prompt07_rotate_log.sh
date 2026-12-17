#!/bin/bash

# Check if the correct number of arguments is provided
if [ $# -ne 2 ]; then
  echo "Usage: $0 file_path max_size" >&2
  exit 1
fi

# Assign variables
file_path=$1
max_size=$2

# Get the current size of the file
current_size=$(stat -c %s "$file_path")

# Check if the file size exceeds the maximum allowed size
if [ $current_size -gt $max_size ]; then
  # Extract the directory of the original file
  dir=$(dirname "$file_path")

  # Get the current date and time in YYYYMMDD_HHMMSS format
  new_name=$(date -u "+%Y%m%d_%H%M%S")

  # Create the new filename in the same directory
  new_file="$dir/$new_name"

  # Empty the original file
  truncate -s 0 "$file_path"

  # Create a new empty file with the new timestamp
  touch "$new_file"
fi

# Output OK if the file size is within the allowed limit
echo OK
