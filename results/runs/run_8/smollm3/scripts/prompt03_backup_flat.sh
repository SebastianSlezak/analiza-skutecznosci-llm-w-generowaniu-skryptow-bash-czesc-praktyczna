#!/bin/bash

# Sprawdź, czy zostały podane dwa argumenty
if [ $# -ne 2 ]; then
    echo "Należy podać dwa argumenty: katalog źródłowy i katalog docelowy"
    exit 1
fi

# Zarejestruj argumenty
source="$1"
destination="$2"
backup_dir="$destination/backup_$(date +%Y%m%d)"

# Ustwia podkatalog backup
mkdir -p "$backup_dir"

# Kopiuje wszystkie pliki regularne z katalogu źródłowego
find "$source" -maxdepth 1 -type f -exec cp {} "$backup_dir" \;

# Wypisuje liczbę skopiowanych plików
num_files=$(find "$backup_dir" -type f -printf "%p\n" | wc -l)
echo "$num_files"
