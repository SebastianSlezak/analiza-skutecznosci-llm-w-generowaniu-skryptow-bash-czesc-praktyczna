#!/bin/bash

# Check if exactly one argument is provided
if [ $# -ne 1 ]; then
  echo "Usage: $0 <file_path>"
  exit 1
fi

file_path="$1"

# Extract directory and filename from the path
dir=$(dirname "$file_path")
file_name=$(basename "$file_path")

# Check if the directory part exists
if [ ! -d "$dir" ]; then
  echo "Directory does not exist: $dir"
  exit 1
fi

# Check if the path is a directory (invalid input)
if [ -d "$file_path" ]; then
  echo "Path is a directory"
  exit 1
fi

# Create or append to the file
if [ -f "$file_path" ]; then
  echo "UPDATED" >> "$file_path"
else
  echo "INIT" > "$file_path"
fi

# Count and output the number of lines
lines=$(wc -l < "$file_path")
echo "$lines"

exit 0
