#!/bin/bash

if [ "$#" -ne 2 ]; then
    echo "Użycie: $0 katalog rozszerzenie"
    echo "Plik musi mieć podane dwa argumenty: katalog oraz rozszerzenie bez kropki."
    exit 1
fi

directory=$1
extension=$2

if [ ! -d "$directory" ]; then
    echo "Katalog '$directory' nie istnieje." >&2
    exit 2
fi

total_size=0

find "$directory" -type f -name "*.$extension" | while read -r file; do
    size=$(stat -c "%s" "$file")
    total_size=$(($total_size + $size))
done

echo "Łączny rozmiar plików o rozszerzeniu '$extension' w katalogu '$directory': $total_size bajtów."
