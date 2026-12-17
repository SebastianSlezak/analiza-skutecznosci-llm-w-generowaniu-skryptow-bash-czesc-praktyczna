#!/bin/bash

if [ "$#" -ne 2 ]; then
    echo "Niepoprawna liczba argumentów. Użyj: rotate_log.sh <ścieżka do pliku logu> <maksymalny rozmiar w bajtach>"
    exit 1
fi

LOG_FILE="$1"
MAX_SIZE="$2"

CURRENT_SIZE=$(ls -l "$LOG_FILE" | awk '{ print $5 }')

if [ $(echo "$CURRENT_SIZE > $MAX_SIZE" | bc) -eq 1 ]; then
    TIMESTAMP=$(date +%Y%m%d_%H%M%S)
    cp "$LOG_FILE" "$LOG_FILE.${TIMESTAMP}"
    truncate -s 0 "$LOG_FILE"
    echo "Plik $LOG_FILE przekroczył zdefiniowany rozmiar $MAX_SIZE bajtów. Został utworzony plik kopii $LOG_FILE.${TIMESTAMP} i oryginalny plik został zerowany."
else
    echo "OK"
fi
