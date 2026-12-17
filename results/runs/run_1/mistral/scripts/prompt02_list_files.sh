#!/bin/bash

if [ -z "$1" ]; then
    echo "Użytkownik musi podać ścieżkę do katalogu" >&2
    exit 2
fi

find "$1" -type f ! -name ".*" -print0 |
sort -z |
while IFS= read -r -d '' file; do
    echo "$file"
done

exit 0
