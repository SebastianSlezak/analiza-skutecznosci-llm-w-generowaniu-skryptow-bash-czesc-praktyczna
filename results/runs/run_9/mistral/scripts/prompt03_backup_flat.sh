#!/bin/bash

if [ $# -ne 2 ]; then
    echo "Usage: $0 <source_directory> <destination_directory>"
    exit 1
fi

SOURCE_DIR="$1"
DEST_DIR="$2"

BACKUP_DIR="$DEST_DIR/backup_$(date +%Y%m%d)"

if [ ! -d "$BACKUP_DIR" ]; then
    mkdir -p "$BACKUP_DIR"
fi

cp -R "$SOURCE_DIR/"* "$BACKUP_DIR/"

echo "Copied $(ls -1 "$BACKUP_DIR" | wc -l) files to $BACKUP_DIR"
