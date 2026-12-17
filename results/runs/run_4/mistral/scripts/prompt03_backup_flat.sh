#!/bin/bash

if [ "$#" -ne 2 ]; then
    echo "Użycie: $0 <source_directory> <destination_directory>"
    echo "Tworzy kopię bezpieczeństwa w podkatalogu backup_YYYYMMDD w celu docelowym, kopiuje wszystkie pliki regularne z katalogu źródłowego do katalogu docelowego (bez podkatalogów) i wypisuje liczbę skopiowanych plików."
    exit 1
fi

SOURCE_DIR="$1"
DEST_DIR="$2"
BACKUP_DIR="${DEST_DIR}/backup_$(date +%Y%m%d)"

if [ ! -d "${BACKUP_DIR}" ]; then
    mkdir -p "${BACKUP_DIR}"
fi

cp -Rt "${SOURCE_DIR}"/* "${BACKUP_DIR}/"
cp_count=$(find "${BACKUP_DIR}" -type f -maxdepth 1 -printf '%f\n' | wc -l)
echo "Kopiowanie ${cp_count} plików do katalogu ${BACKUP_DIR}"
