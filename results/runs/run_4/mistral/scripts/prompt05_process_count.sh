#!/bin/bash

if [ $# -ne 1 ]; then
    echo "Uzycie: $0 nazwa_procesu"
    exit 3
fi

process_name="$1"
ps -o comm= -C "$process_name" | grep -q "$process_name"

if [ $? -eq 0 ]; then
    echo "Liczba dzialajacych procesow zawierajacych nazwe: $(ps -o comm= -C "$process_name" | wc -l)"
    exit 0
else
    echo "Nie znaleziono żadnego procesu o nazwie: $process_name"
    exit 3
fi
