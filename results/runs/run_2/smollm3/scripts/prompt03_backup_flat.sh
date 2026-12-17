#!/bin/bash

# Sprawdzenie ilości argumentów
if [ $# -ne 2 ]; then
    echo "Skrypt potrzebuje dwóch argumentów: katalog źródłowy i katalog docelowy." >&2
    exit 1
fi

# Ustawianie nazwisków katalogów
SOURCE=$1
DESTINATION=$2

# Generowanie nazwy podkatalogu backup
DATE=$(date +%Y%m%d)
BACKUP_DIR="$DESTINATION/backup_${DATE}"
mkdir -p "$BACKUP_DIR"

# Kompilacja plików regularnych z katalogu źródłowego
num=0
for file in $(find "$SOURCE" -maxdepth 1 -type f); do
    cp "$file" "$BACKUP_DIR"
    num=$((num + 1))
done

# Wypisanie liczby skopiowanych plików
echo "$num"
