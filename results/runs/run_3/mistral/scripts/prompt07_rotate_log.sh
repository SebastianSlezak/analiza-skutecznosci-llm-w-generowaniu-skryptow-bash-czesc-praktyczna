#!/bin/bash

if [ "$#" -ne 2 ]; then
    echo "Błędna liczba argumentów"
    exit 1
fi

LOG_FILE="$1"
MAX_SIZE="$2"

if [ ! -f "$LOG_FILE" ]; then
    echo "Plik $LOG_FILE nie istnieje"
    exit 1
fi

CURRENT_SIZE=$(stat -c "%s" "$LOG_FILE")

if [ "$CURRENT_SIZE" -gt "$MAX_SIZE" ]; then
    DATE=$(date +"%Y%m%d_%H%M%S")
    BASE_NAME=$(basename "$LOG_FILE")
    ROTATED_LOG="${LOG_FILE}.${DATE}"
    mv "$LOG_FILE" "$ROTATED_LOG"
    touch "$LOG_FILE"
fi

echo "OK"
