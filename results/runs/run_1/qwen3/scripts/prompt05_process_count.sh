#!/bin/bash

# Zliczanie procesów, których komenda zawiera argument
count=$(ps -e -o command= | grep -c "$1")

# Wypisanie liczby procesów
echo "$count"

# Sprawdzenie czy liczba procesów jest większa niż zero
if [ "$count" -gt 0 ]; then
    exit 0
else
    exit 3
fi
