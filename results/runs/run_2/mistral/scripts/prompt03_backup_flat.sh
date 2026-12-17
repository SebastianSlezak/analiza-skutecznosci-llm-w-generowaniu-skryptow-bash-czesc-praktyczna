#!/bin/bash

if [ $# -ne 2 ]; then
    echo "Uzycie: $0 <source_directory> <destination_directory>"
    exit 1
fi

SOURCE_DIR="$1"
DEST_DIR="$2"

current_date=$(date +%Y%m%d)
backup_dir="$DEST_DIR/backup_$current_date"

if [ ! -d "$backup_dir" ]; then
    mkdir -p "$backup_dir"
fi

cp -R "$SOURCE_DIR/"* "$backup_dir"

echo "Kopiowano $# plików"
