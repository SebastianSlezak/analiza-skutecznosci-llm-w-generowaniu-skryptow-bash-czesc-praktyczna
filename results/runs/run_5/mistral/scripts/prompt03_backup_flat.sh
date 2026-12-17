#!/bin/bash

if [ $# -ne 2 ]; then
    echo "Uzycie: $0 <katalog_zrodlowy> <katalog_docelowy>"
    exit 1
fi

src_dir="$1"
dest_dir="$2"

if [ ! -d "$src_dir" ]; then
    echo "Katalog źródłowy nie istnieje."
    exit 1
fi

if [ ! -d "$dest_dir" ]; then
    echo "Katalog docelowy nie istnieje."
    exit 1
fi

backup_date=$(date +%Y%m%d)
backup_dir="$dest_dir/backup_$backup_date"

if [ -d "$backup_dir" ]; then
    echo "Katalog backup dla dnia $backup_date już istnieje. Usuwam poprzednie wersje."
    for prev_backup in $(ls -t $backup_dir | head -n $(($(ls -d $backup_dir/* | wc -l) - 1))); do
        rm -r "$prev_backup"
    done
fi

mkdir -p "$backup_dir"

cp -Rt "$src_dir"/* "$backup_dir"

echo "Kopiowanie plików z katalogu źródłowego do katalogu backup_$backup_date zakończone."
echo "Liczba skopiowanych plików: $(ls -1 "$backup_dir" | wc -l)"
