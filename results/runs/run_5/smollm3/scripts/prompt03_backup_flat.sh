#!/bin/bash

# Check if the correct number of arguments is provided
if [ $# -ne 2 ]; then
  echo "Error: Expected 2 arguments. Usage: $0 <source_dir> <target_dir>" >&2
  exit 1
fi

# Assign source and target directories from the arguments
SRC_DIR="$1"
TARGET_DIR="$2"

# Get the current date in YYYYMMDD format
DATE=$(date +"%Y%m%d")
BACKUP_DIR="$TARGET_DIR/$DATE"
mkdir -p "$BACKUP_DIR"  # Create the backup directory

# Copy all regular files from the source directory to the backup directory
for file in $(find "$SRC_DIR" -maxdepth 1 -type f); do
  cp "$file" "$BACKUP_DIR/$file"
done

# Count the number of copied files
count=$(find "$BACKUP_DIR" -maxdepth 1 -type f | wc -l)
echo "$count"
