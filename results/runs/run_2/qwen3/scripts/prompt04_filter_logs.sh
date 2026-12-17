#!/bin/bash

# Sprawdzenie liczby argumentów i braku poziomu logowania
if [ -z "$2" ]; then
    echo "Level not provided" 1>&2
    exit 1
fi

# Sprawdzenie istnienia pliku logu
if [ ! -f "$1" ]; then
    echo "File not found" 1>&2
    exit 2
fi

# Filtracja linii zaczynających się od [POZIOM]
grep -E "^$$2$$" "$1"
