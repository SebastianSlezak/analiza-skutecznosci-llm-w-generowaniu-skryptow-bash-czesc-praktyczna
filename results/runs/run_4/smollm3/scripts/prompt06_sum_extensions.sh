#!/bin/bash

# Check if the directory exists
if [ ! -d "$1" ]; then
  echo "Error: Directory not found." >&2
  exit 2
fi

# Get the extension without the dot
extension="${2%.*}"

# Calculate the total size
sum=0
find "$1" -maxdepth 1 -type f | while read -r file; do
  ext="$(stat -c "%x" "$file")"
  if [[ "$ext" == "$extension" ]]; then
    size=$(stat -c "%s" "$file")
    sum=$((sum + size))
  fi
done

# Output the total size
echo "$sum"
