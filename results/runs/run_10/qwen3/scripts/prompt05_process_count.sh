#!/bin/bash

# Sprawdzamy, czy podano dokładnie jeden argument
if [ "$#" -ne 1 ]; then
    exit 1
fi

process_name="$1"

# Pobieramy listę procesów i zliczamy te, których komenda zawiera podany argument
count=$(ps -e -o command | grep -c "$process_name")

# Wypisujemy liczbę procesów
echo "$count"

# Sprawdzamy, czy liczba jest większa niż 0
if [ "$count" -gt 0 ]; then
    exit 0
else
    exit 3
fi
