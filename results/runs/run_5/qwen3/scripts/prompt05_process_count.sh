#!/bin/bash

# Sprawdzenie, czy podano dokładnie jeden argument
if [ "$#" -ne 1 ]; then
    echo "Użycie: $0 <nazwa_procesu>"
    exit 1
fi

# Pobranie nazwy procesu do wyszukania
process_name="$1"

# Wyszukiwanie procesów i liczenie dopasowanych
count=$(ps -e -o command= | grep -F -c "$process_name")

# Wypisanie liczby znalezionych procesów
echo "$count"

# Sprawdzenie, czy znaleziono co najmniej jeden proces
if [ "$count" -gt 0 ]; then
    exit 0
else
    exit 3
fi
