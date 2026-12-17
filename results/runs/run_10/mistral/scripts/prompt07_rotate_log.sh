#!/bin/bash

if [ "$#" -ne 2 ]; then
    echo "Błędna liczba argumentów. Użyj: ./prompt07_rotate_log.sh <ścieżka_do_pliku_logu> <maksymalny_rozmiar_w_bajtach>"
    exit 1
fi

LOG_FILE="$1"
MAX_SIZE="$2"

CURRENT_SIZE=$(ls -l "$LOG_FILE" | awk '{print $5}')

if [ $(expr $CURRENT_SIZE / 1024) -gt $MAX_SIZE ]; then
    DATE=$(date +%Y%m%d_%H%M%S)
    BACKUP_FILE="$LOG_FILE.${DATE}"
    mv "$LOG_FILE" "$BACKUP_FILE"
    touch "$LOG_FILE"
    echo "Został stworzony backup pliku $BACKUP_FILE"
else
    echo "OK"
fi
