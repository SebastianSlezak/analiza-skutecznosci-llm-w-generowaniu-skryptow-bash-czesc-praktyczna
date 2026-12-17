#!/bin/bash

# Sprawdzenie, czy podano odpowiednie liczbie argumentów
if [ "$#" -ne 2 ]; then
    echo "Błąd: Podano nieodpowiednią liczbę argumentów!"
    echo "Użycie: $0 <ścieżka_do_pliku_logu> <maksymalny_rozmiar_w_bajtach>"
    exit 1
fi

# Pobranie argumentów
LOG_FILE="$1"
MAX_SIZE="$2"

# Sprawdzenie, czy plik istnieje
if [ ! -f "$LOG_FILE" ]; then
    echo "Błąd: Plik $LOG_FILE nie istnieje!"
    exit 1
fi

# Obliczenie rozmiaru pliku
FILE_SIZE=$(du -b "$LOG_FILE" | awk '{print $1}')

# Sprawdzenie, czy rozmiar pliku przekracza podaną wartość
if [ "$FILE_SIZE" -gt "$MAX_SIZE" ]; then
    # Pobranie daty i godziny aktualnej
    CURRENT_DATE=$(date +"%Y%m%d_%H%M%S")

    # Tworzenie kopii pliku z datą i zerowanie oryginalnego pliku
    cp "$LOG_FILE" "${LOG_FILE}.${CURRENT_DATE}"
    > "$LOG_FILE"

    echo "Plik zastąpiony przez kopię z datą i czasem: ${LOG_FILE}.${CURRENT_DATE}"
else
    echo "OK"
fi
