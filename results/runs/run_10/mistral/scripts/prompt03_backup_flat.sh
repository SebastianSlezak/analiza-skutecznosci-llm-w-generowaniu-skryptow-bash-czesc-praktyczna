#!/bin/bash

if [ "$#" -ne 2 ]; then
    echo "Użyj: $0 źródłowy_katalog docelowy_katalog"
    exit 1
fi

src_dir="$1"
dest_dir="$2"

backup_date=$(date +%Y%m%d)
backup_dir="$dest_dir/backup_$backup_date"

if [ ! -d "$backup_dir" ]; then
    mkdir -p "$backup_dir"
fi

cp -Rt "$src_dir/" "$backup_dir/"

echo "Skopiowano $(find "$backup_dir" -type f | wc -l) plików do $backup_dir"
