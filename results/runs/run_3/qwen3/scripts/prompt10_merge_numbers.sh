#!/bin/bash

valid_files=()

# Iteracja po wszystkich przekazanych plikach
for file in "$@"; do
    if [ -f "$file" ]; then
        valid_files+=("$file")
    else
        echo "File $file does not exist." >&2
    fi
done

# Sprawdzenie, czy istnieje co najmniej jeden poprawny plik
if [ ${#valid_files[@]} -eq 0 ]; then
    exit 5
fi

# Odczyt zawartości wszystkich plików, sortowanie i usuwanie duplikatów
cat "${valid_files[@]}" | sort -n | uniq
exit 0
