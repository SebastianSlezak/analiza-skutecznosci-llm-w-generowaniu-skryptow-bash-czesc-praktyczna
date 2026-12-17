#!/bin/bash

# Sprawdzenie, czy podano oba argumenty
if [ -z "$2" ]; then
    echo "Usage: $0 <file> <level>" >&2
    exit 1
fi

# Sprawdzenie, czy plik istnieje
if [ ! -f "$1" ]; then
    echo "File not found." >&2
    exit 2
fi

# Filtracja linii zaczynających się od [POZIOM]
grep -E "^$$$2$$" "$1"
