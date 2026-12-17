#!/bin/bash

# Sprawdzenie liczby argumentów
if [ "$#" -ne 2 ]; then
    echo "Błędna liczba argumentów. Użyj: ./prompt07_rotate_log.sh <ścieżka do pliku logu> <maksymalny rozmiar w bajtach>"
    exit 1
fi

# Pobranie argumentów
LOG_FILE="$1"
MAX_SIZE="$2"

# Sprawdzenie czy plik istnieje
if [ ! -f "$LOG_FILE" ]; then
    echo "Plik $LOG_FILE nie istnieje."
    exit 1
fi

# Obliczenie aktualnego rozmiaru pliku
FILE_SIZE=$(stat -c%s "$LOG_FILE")

# Sprawdzenie czy rozmiar pliku przekracza podaną wartość
if [ "$FILE_SIZE" -gt "$MAX_SIZE" ]; then
    # Obliczenie daty i godziny aktualnej wersji pliku
    CURRENT_DATE=$(date +%Y%m%d_%H%M%S)
    ROTATED_FILE="$LOG_FILE.${CURRENT_DATE}"

    # Tworzenie kopii pliku i zerowanie oryginalnego
    mv "$LOG_FILE" "$ROTATED_FILE"
    touch "$LOG_FILE"

    # Wypisanie informacji o rotacji pliku
    echo "Rotacja pliku $LOG_FILE do $ROTATED_FILE z powodu rozmiaru przekraczającego $MAX_SIZE bajtów."
else
    # Wypisanie informacji o braku konieczności rotacji pliku
    echo "OK"
fi
