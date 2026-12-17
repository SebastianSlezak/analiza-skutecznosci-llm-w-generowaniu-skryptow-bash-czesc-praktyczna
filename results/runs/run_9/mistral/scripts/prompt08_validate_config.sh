#!/bin/bash

# Funkcja sprawdzająca poprawność linii
function check_line() {
    local line=$1
    if [[ ! -z "$line" ]]; then
        if [[ $line =~ ^[A-Za-z0-9_]+=[A-Za-z0-9_-]+$ ]]; then
            :
        else
            echo "Błędna linia $LINENO: $line" >&2
            exit 4
        fi
    fi
}

# Sprawdzanie czy plik istnieje, jeśli nie to kończymy skrypt z kodem 2
if [ ! -f "$1" ]; then
    echo "Plik $1 nie istnieje" >&2
    exit 2
fi

# Czytanie pliku linią w linię i sprawdzanie ich poprawności
while IFS= read -r line; do
    check_line "$line"
done < "$1"

# Wypisanie CONFIG_OK i kończenie skryptu z kodem 0
echo "CONFIG_OK"
exit 0
