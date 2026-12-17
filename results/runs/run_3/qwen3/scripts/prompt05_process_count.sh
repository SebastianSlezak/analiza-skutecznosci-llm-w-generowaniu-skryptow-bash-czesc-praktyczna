#!/bin/bash

# Sprawdzenie czy podano dokładnie jeden argument
if [ "$#" -ne 1 ]; then
    exit 1
fi

process_name="$1"

# Pobranie liczby procesów zawierających nazwę w kolumnie COMMAND
count=$(ps -e -o command= | grep -c "$process_name")

# Wypisanie liczby procesów
echo "$count"

# Sprawdzenie liczby procesów i wyjście z odpowiednim kodem
if [ "$count" -gt 0 ]; then
    exit 0
else
    exit 3
fi
