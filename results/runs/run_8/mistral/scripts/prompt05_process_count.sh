#!/bin/bash

# Pobieranie argumentu
PROCESS_NAME="$1"

# Sprawdzanie czy podano argument
if [ -z "$PROCESS_NAME" ]; then
    echo "Użyj: $0 nazwa_procesu"
    exit 3
fi

# Wyszukiwanie procesu i liczenie jego ilości
COUNT=$(ps ax | grep -v grep | grep "$PROCESS_NAME" | wc -l)

# Wypisywanie wyników
if [ $COUNT -gt 0 ]; then
    ps ax | grep -v grep | grep "$PROCESS_NAME" | awk '{print $8}'
    exit 0
else
    echo "Nie znaleziono żadnego procesu o nazwie $PROCESS_NAME"
    exit 3
fi
