#!/bin/bash

# Sprawdzenie liczby argumentów
if [ $# -ne 2 ]; then
    exit 1
fi

# Przypisanie argumentów
SOURCE="$1"
DESTINATION="$2"

# Tworzenie katalogu docelowego
BACKUP_DIR="$DESTINATION/backup_$(date +%Y%m%d)"
mkdir -p "$BACKUP_DIR"

# Liczenie liczby plików do skopiowania
FILE_COUNT=$(find "$SOURCE" -maxdepth 1 -type f | wc -l)

# Skopiowanie plików
find "$SOURCE" -maxdepth 1 -type f -print0 | xargs -0 cp -f -t "$BACKUP_DIR"

# Wyświetlenie liczby skopiowanych plików
echo "$FILE_COUNT"
