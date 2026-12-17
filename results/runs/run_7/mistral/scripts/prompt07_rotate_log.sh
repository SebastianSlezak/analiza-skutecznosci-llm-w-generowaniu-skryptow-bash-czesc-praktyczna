#!/bin/bash

# Sprawdzenie liczby argumentów
if [ "$#" -ne 2 ]; then
    echo "Błąd: Podano niepoprawną liczbę argumentów. Wymagany format: <ścieżka_do_pliku_logu> <maksymalny_rozmiar_w_bajtach>"
    exit 1
fi

# Pobranie argumentów
LOG_FILE="$1"
MAX_SIZE="$2"

# Sprawdzenie czy plik istnieje
if [ ! -f "$LOG_FILE" ]; then
    echo "Błąd: Plik $LOG_FILE nie istnieje."
    exit 1
fi

# Obliczenie obecnego rozmiaru pliku
FILE_SIZE=$(ls -l "$LOG_FILE" | awk '{ print $5 }')

# Sprawdzenie czy rozmiar pliku przekracza podaną wartość
if [ "$FILE_SIZE" -gt "$MAX_SIZE" ]; then
    # Obliczenie daty i czasu aktualnego pliku
    CURRENT_DATE=$(date +"%Y%m%d_%H%M%S")

    # Tworzenie kopii pliku
    cp "$LOG_FILE" "$LOG_FILE.${CURRENT_DATE}"

    # Zerowanie oryginalnego pliku
    > "$LOG_FILE"

    echo "Informacja: Plik $LOG_FILE został zrotowany i zresetowany. Zarchiwizowany jako $LOG_FILE.${CURRENT_DATE}"
else
    echo "OK"
fi
