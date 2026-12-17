#!/bin/bash

# Sprawdzenie, czy podano dokładnie jeden argument
if [ $# -ne 1 ]; then
    echo "Użycie: $0 <nazwa_procesu>"
    exit 1
fi

# Pobranie nazwy procesu
process_name="$1"

# Zliczenie procesów zawierających nazwę w kolumnie COMMAND
count=$(ps -e -o command= | grep -c "$process_name")

# Wyświetlenie liczby procesów
echo "$count"

# Sprawdzenie liczby procesów i zakończenie skryptu odpowiednim kodem wyjścia
if [ "$count" -gt 0 ]; then
    exit 0
else
    exit 3
fi
