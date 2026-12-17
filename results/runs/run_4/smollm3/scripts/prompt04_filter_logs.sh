#!/bin/bash

# Sprawdzenie, czy zostało podane 2 argumenty
if [ $# -ne 2 ]; then
    echo "Nie podano 2 argumentów." >&2
    exit 1
fi

log_file="$1"
log_level="$2"

# Sprawdzenie, czy plik istnieje
if [ ! -f "$log_file" ]; then
    echo "Plik nie istnieje." >&2
    exit 2
fi

# Przeszukiwanie pliku i wyświetlenie linii, które zaczynają się od podanego poziomu logowania
while read -r line; do
    if [[ $line =~ ^$log_level$ ]]; then
        echo "$line"
    fi
done < "$log_file"
