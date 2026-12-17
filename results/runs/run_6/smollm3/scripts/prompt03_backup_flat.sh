#!/bin/bash

# Check if the correct number of arguments is provided
if [ $# -ne 2 ]; then
    echo "Usage: $0 <source directory> <destination directory>"
    exit 1
fi

# Get the current date in YYYYMMDD format
backup_dir=$(date +%Y%m%d)

# Construct the full path to the backup directory in the destination
backup_dir_full=$2/$backup_dir

# Remove the existing backup directory if it exists
if [ -d "$backup_dir_full" ]; then
    rm -rf "$backup_dir_full"
fi

# Create the backup directory
mkdir -p "$backup_dir_full"

# Copy all regular files from the source directory to the backup directory
find "$1" -maxdepth 1 -type f -exec cp {} "$backup_dir_full" \+

# Count the number of copied files
num_files=$(find "$1" -maxdepth 1 -type f | wc -l)

# Print the number of copied files
echo "Number of copied files: $num_files"

# Exit the script with a success status
exit 0
