#!/bin/bash

if [ -z "$1" ]; then
    echo "Nie podano nazwy procesu."
    exit 3
fi

process_count=$(ps -o command | grep -c "$1")

if [ $process_count -gt 0 ]; then
    ps -o command | grep "$1"
    exit 0
else
    echo "Nie znaleziono żadnego procesu o nazwie: $1"
    exit 3
fi
