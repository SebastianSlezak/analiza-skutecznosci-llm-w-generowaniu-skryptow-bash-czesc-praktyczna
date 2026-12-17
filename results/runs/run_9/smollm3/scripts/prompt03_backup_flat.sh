#!/bin/bash

# Check if the correct number of arguments is provided
if [ $# -ne 2 ]; then
    echo "Error: Requires two arguments (source directory and destination directory)."
    exit 1
fi

SOURCE=$1
DESTINATION=$2

# Check if the source directory exists
if [ ! -d "$SOURCE" ]; then
    echo "Error: Source directory does not exist."
    exit 1
fi

# Generate the backup directory name based on the current date
DATE=$(date +"%Y%m%d")
DEST_BACKUP="$DESTINATION/backup_$DATE"

# Create the backup directory if it doesn't exist
mkdir -p "$DEST_BACKUP"

# Copy all regular files from the source directory to the backup directory
find "$SOURCE" -type f -exec cp {} "$DEST_BACKUP/" \;

# Count the number of files copied
COUNT=$(ls -1 "$DEST_BACKUP/" | wc -l)

# Print the number of copied files
echo "$COUNT"
