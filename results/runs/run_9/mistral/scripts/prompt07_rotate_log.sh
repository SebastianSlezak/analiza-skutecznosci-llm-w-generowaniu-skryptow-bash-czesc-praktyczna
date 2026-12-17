#!/bin/bash

if [ "$#" -ne 2 ]; then
    echo "Błędna liczba argumentów. Użycie: prompt07_rotate_log.sh <ścieżka do pliku logu> <maksymalny rozmiar w bajtach>"
    exit 1
fi

FILE_PATH="$1"
MAX_SIZE="$2"
FILE_SIZE=$(stat -c %s "$FILE_PATH")

if [ "$FILE_SIZE" -gt "$MAX_SIZE" ]; then
    DATE=$(date '+%Y%m%d_%H%M%S')
    BACKUP_FILE="${FILE_PATH}.${DATE}"
    cp "$FILE_PATH" "$BACKUP_FILE"
    truncate -s 0 "$FILE_PATH"
    echo "Plik $FILE_PATH zastąpiony kopią ${BACKUP_FILE}"
else
    echo "OK"
fi
