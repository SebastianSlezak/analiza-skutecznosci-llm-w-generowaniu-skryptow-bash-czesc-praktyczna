#!/bin/bash

if [ $# -ne 2 ]; then
    echo "Użycie: $0 <source_directory> <destination_directory>"
    echo "Kopiowanie plików z katalogu źródłowego do katalogu docelowego, tworząc podkatalog backup_YYYYMMDD i kopiując wszystkie pliki regularne z katalogu źródłowego"
    exit 1
fi

source_dir=$1
dest_dir=$2
dest_backup_dir=${dest_dir}/backup_$(date +%Y%m%d)

if [ ! -d ${dest_backup_dir} ]; then
    mkdir -p ${dest_backup_dir}
fi

cp -Rt ${source_dir}/ ${dest_backup_dir}/
num_files=$(find ${dest_backup_dir} -type f | wc -l)
echo "Kopiowanie zakończone. Skopiowano $num_files plików."
