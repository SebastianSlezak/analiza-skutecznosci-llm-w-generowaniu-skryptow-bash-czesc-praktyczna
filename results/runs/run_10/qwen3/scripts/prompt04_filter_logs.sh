#!/bin/bash

# Sprawdzenie liczby argumentów
if [ $# -ne 2 ]; then
    echo "Usage: $0 <file> <level>" >&2
    exit 1
fi

# Sprawdzenie istnienia pliku
if [ ! -f "$1" ]; then
    echo "File not found" >&2
    exit 2
fi

# Filtracja linii zaczynających się od [POZIOM]
grep "^$$$2$$" "$1"
