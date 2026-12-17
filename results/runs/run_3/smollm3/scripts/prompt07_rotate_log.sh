#!/bin/bash

# Check if the correct number of arguments is provided
if [ $# -ne 2 ]; then
  echo "Usage: $0 file max_size" >&2
  exit 1
fi

file="$1"
max_size="$2"

# Check if the file exists
if [ ! -f "$file" ]; then
  echo "Error: File '$file' does not exist." >&2
  exit 1
fi

# Calculate the file size
size=$(wc -c < "$file")

# Check if the file size exceeds the maximum allowed size
if [ $size -gt $max_size ]; then
  # Get the directory of the original file
  dir=$(dirname "$file")

  # Extract the filename and basename
  filename="${file##*/}"
  basename="${filename%.*}"

  # Create the new log file with a timestamped name
  newname="$dir/${basename}_$(date +"%Y%m%d_%H%M%S").log"
  touch "$newname"

  # Empty the original file
  truncate -s0 "$file"

  # Output the success message
  echo "OK"
else
  # Output the success message if the file size is within the allowed limit
  echo "OK"
fi
