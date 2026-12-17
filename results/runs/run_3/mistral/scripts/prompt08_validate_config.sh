#!/bin/bash

# Funkcja sprawdzająca poprawność formatu linii
function validate_line() {
    local line=$1
    if [[ $line == *[[:space:]]*=*[[:space:]]* ]]; then
        echo "Error on line ${LINENO}: ${line}" >&2
        exit 4
    fi
}

# Sprawdzenie czy plik istnieje
if [ ! -f "$1" ]; then
    echo "File not found: $1" >&2
    exit 2
fi

# Sprawdzenie czy wszystkie linie są poprawne
ulimit -l unlimited
while IFS= read -r line
do
    validate_line "$line"
done < "$1"

# Wypisanie komunikatu gdy wszystkie linie są poprawne
if [ $? -eq 0 ]; then
    echo "CONFIG_OK"
    exit 0
fi
