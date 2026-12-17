#!/bin/bash

if [ "$#" -ne 2 ]; then
    echo "Użyj: ./prompt07_rotate_log.sh <ścieżka do pliku logu> <maksymalny rozmiar w bajtach>"
    exit 1
fi

LOG_FILE="$1"
MAX_SIZE="$2"
CURRENT_SIZE=$(wc -c "$LOG_FILE" | awk '{ print $1 }')

if [ "$CURRENT_SIZE" -gt "$MAX_SIZE" ]; then
    DATE=$(date +%Y%m%d_%H%M%S)
    BACKUP_FILE="${LOG_FILE}.${DATE}"
    mv "$LOG_FILE" "$BACKUP_FILE"
    touch "$LOG_FILE"
    echo "Plik $LOG_FILE został skopiowany jako $BACKUP_FILE"
else
    echo "OK"
fi
