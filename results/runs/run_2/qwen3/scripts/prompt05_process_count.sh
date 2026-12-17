#!/bin/bash

# Sprawdzenie, czy podano dokładnie jeden argument
if [ "$#" -ne 1 ]; then
    exit 3
fi

process_name="$1"

# Pobranie liczby procesów z daną nazwą w kolumnie COMMAND
count=$(ps -e -o command= | grep -c "$process_name")

# Wypisanie liczby procesów
echo "$count"

# Sprawdzenie, czy liczba procesów jest większa niż 0
if [ "$count" -gt 0 ]; then
    exit 0
else
    exit 3
fi
