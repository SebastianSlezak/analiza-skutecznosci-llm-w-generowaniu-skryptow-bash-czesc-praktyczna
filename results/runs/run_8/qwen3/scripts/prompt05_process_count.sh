#!/bin/bash

# Sprawdzenie, czy podano dokładnie jeden argument
if [ -z "$1" ]; then
    exit 1
fi

# Pobranie liczby procesów z kolumny COMMAND zawierających nazwę procesu
count=$(ps -e -o command= | grep -c "$1")

# Wypisanie liczby procesów
echo "$count"

# Sprawdzenie, czy liczba procesów jest większa niż 0
if [ "$count" -gt 0 ]; then
    exit 0
else
    exit 3
fi
