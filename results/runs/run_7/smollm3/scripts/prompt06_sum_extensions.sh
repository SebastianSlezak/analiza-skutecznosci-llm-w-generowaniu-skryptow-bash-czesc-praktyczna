#!/bin/bash

# Check if exactly two arguments are provided
if [ $# -ne 2 ]; then
  >&2 echo "Error: Expected 2 arguments: directory and extension"
  exit 2
fi

directory=$1
extension=$2

# Check if the provided directory exists
if [ ! -d "$directory" ]; then
  >&2 echo "Error: Directory '$directory' does not exist"
  exit 2
fi

# Initialize the sum of file sizes
sum=0

# Iterate over all files in the directory
for file in "$directory"/*; do
  # Only process regular files (not directories)
  if [[ -f "$file" ]]; then
    # Extract the filename
    basename=$(basename "$file")
    # Extract the extension
    extension=${basename##*.}
    # Check if the extension matches the provided one
    if [[ "$extension" == "$2" ]]; then
      # Get the size of the file
      size=$(stat -c %s "$file")
      # Add the size to the total sum
      sum=$((sum + size))
    fi
  fi
done

# Output the total size
echo "$sum"
