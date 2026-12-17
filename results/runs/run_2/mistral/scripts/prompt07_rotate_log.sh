#!/bin/bash

# Weryfikacja poprawności argumentów
if [ "$#" -ne 2 ]; then
    echo "Błędna liczba argumentów. Użyj: prompt07_rotate_log.sh <ścieżka do pliku logu> <maksymalny rozmiar w bajtach>"
    exit 1
fi

# Wczytanie zmiennych
LOG_FILE="$1"
LOG_SIZE="$2"

# Sprawdzenie rozmiaru pliku logu
LOG_SIZE_BYTES=$(ls -lh "$LOG_FILE" | awk '{print $5}')

if [ "$LOG_SIZE_BYTES" -gt "$LOG_SIZE" ]; then
    # Pobranie daty i godziny obecnej
    CURRENT_DATE=$(date +%Y%m%d_%H%M%S)

    # Tworzenie kopii pliku logu
    cp "$LOG_FILE" "$LOG_FILE.${CURRENT_DATE}"

    # Zerowanie oryginalnego pliku
    echo > "$LOG_FILE"

    echo "Plik logu (${LOG_FILE}) zastąpiony kopią (${LOG_FILE}.${CURRENT_DATE}) i zerowany."
else
    echo "Rozmiar pliku logu (${LOG_FILE}) nie przekracza wartości (${LOG_SIZE}). OK."
fi
