#!/bin/bash

process_name="$1"

# Zliczanie procesów, których komenda zawiera nazwę procesu
count=$(ps -e -o command= | grep -F "$process_name" | wc -l)

# Wypisanie liczby procesów
echo "$count"

# Sprawdzenie i zwrócenie odpowiedniego kodu zakończenia
if [ "$count" -gt 0 ]; then
    exit 0
else
    exit 3
fi
