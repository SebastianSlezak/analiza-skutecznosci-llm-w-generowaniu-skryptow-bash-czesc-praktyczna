#!/bin/bash

# Sprawdzenie, czy podano dokładnie jeden argument
if [ $# -ne 1 ]; then
    exit 1
fi

process_name="$1"

# Pobranie listy procesów i zliczenie tych, których komenda zawiera nazwę
count=$(ps -e -o command= | awk 'NR>1 {print}' | grep -c "$process_name")

# Wypisanie liczby procesów
echo "$count"

# Wyjście z kodem 0 lub 3
if [ "$count" -gt 0 ]; then
    exit 0
else
    exit 3
fi
