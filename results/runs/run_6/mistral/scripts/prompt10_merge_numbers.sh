#!/bin/bash

# Funkcja sprawdzająca czy plik istnieje
check_file() {
    if [ ! -f "$1" ]; then
        echo "Error: File $1 does not exist." >&2
        return 1
    fi
}

# Funkcja łącząca i sortująca liczby całkowite z plików
merge_and_sort_numbers() {
    local num_array=()
    while IFS= read -r line; do
        num_array+=("$line")
    done
    sort -o <(printf '%s\n' "${num_array[@]}")
    uniq
}

# Sprawdzanie argumentów i wykonywanie skryptu
if [ "$#" -eq 0 ]; then
    echo "Usage: $0 <file1> [<file2> ...]" >&2
    exit 1
fi

# Sprawdzenie każdego pliku i przetworzenie go, jeśli istnieje
for file in "$@"; do
    check_file "$file" || continue
    merge_and_sort_numbers <"$file"
done

# Sprawdzenie, czy wszystkie pliki zostały przetworzone
if [ "$(ls -1 "$@" | wc -l)" -ne "$#" ]; then
    echo "Error: Not all provided files were processed." >&2
    exit 5
fi

exit 0
