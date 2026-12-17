#!/bin/bash

if [ $# -ne 2 ]; then
    echo "Użycie: $0 <source_directory> <target_directory>"
    exit 1
fi

SOURCE_DIR=$1
TARGET_DIR=$2

BACKUP_DIR=$(basename $SOURCE_DIR)_$(date +%Y%m%d)
mkdir -p $TARGET_DIR/$BACKUP_DIR

find $SOURCE_DIR -type f -print0 | while read -d '' -a FILE
do
    cp --preserve=* $FILE $TARGET_DIR/$BACKUP_DIR/
done

echo "Kopiowano $(find $SOURCE_DIR -type f | wc -l) plików do $TARGET_DIR/$BACKUP_DIR"
