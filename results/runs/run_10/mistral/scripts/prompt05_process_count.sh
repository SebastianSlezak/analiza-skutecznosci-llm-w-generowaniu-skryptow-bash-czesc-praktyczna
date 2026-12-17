#!/bin/bash

if [ $# -ne 1 ]; then
    echo "Użycie: $0 <nazwa_procesu>"
    exit 3
fi

process_count=$(ps aux | grep -v grep | grep "$1" | wc -l)

if [ $process_count -gt 0 ]; then
    ps aux | grep -v grep | grep "$1" | grep -v PID | grep -v USER | awk '{print $11}'
    exit 0
elif [ $process_count -eq 0 ]; then
    echo "Nie znaleziono żadnego procesu o nazwie: $1"
    exit 3
else
    echo "Błąd wykonywania skryptu"
    exit 3
fi
