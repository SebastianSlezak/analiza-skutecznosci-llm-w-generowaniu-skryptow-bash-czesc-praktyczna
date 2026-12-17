#!/bin/bash

if [ "$#" -ne 2 ]; then
    echo "Użycie: $0 <source_directory> <target_directory>"
    exit 1
fi

SOURCE_DIR="$1"
TARGET_DIR="$2"
DATE=$(date +%Y%m%d)
BACKUP_DIR="${TARGET_DIR}/backup_${DATE}"

if [ ! -d "${BACKUP_DIR}" ]; then
    mkdir -p "${BACKUP_DIR}"
fi

cp -Rt "${SOURCE_DIR}"/* "${BACKUP_DIR}"
COPIED_FILES=$(find "${BACKUP_DIR}" -type f | wc -l)

echo "Skopiowano ${COPIED_FILES} plików do ${BACKUP_DIR}"
