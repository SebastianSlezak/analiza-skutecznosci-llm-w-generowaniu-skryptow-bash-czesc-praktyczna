#!/bin/bash

if [ "$#" -ne 2 ]; then
    echo "Użyj: $0 źródłowy_katalog docelowy_katalog"
    exit 1
fi

src_dir="$1"
dest_dir="$2"
backup_dir="${dest_dir}/backup_$(date +%Y%m%d)"

mkdir -p "${backup_dir}"

cp -Rt "${src_dir}"/* "${backup_dir}"

echo "Skopiowano ${#files} plików do katalogu ${backup_dir}"

files=($(ls -1 "${backup_dir}" | grep -v '\.' | wc -l))
