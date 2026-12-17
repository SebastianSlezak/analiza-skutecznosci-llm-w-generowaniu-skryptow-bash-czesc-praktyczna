#!/bin/bash

# Przyjmowanie jednego argumentu - nazwy procesu
if [ $# -ne 1 ]; then
    echo "Uzycie: $0 nazwa_procesu"
    exit 3
fi

# Użycie polecenia ps do wyświetlenia wszystkich procesów
processes=$(ps aux | grep "$1" | grep -v grep)

# Sprawdzenie czy zostały znalezione jakiekolwiek procesy
if [[ -z "$processes" ]]; then
    echo "Nie znaleziono żadnego procesu o nazwie: $1"
    exit 3
else
    # Wyświetlenie liczby procesów z nazwą
    echo "Liczba procesów zawierających nazwę: $1"
    echo "$processes" | awk '{print $2}'
    exit 0
fi
