#!/bin/bash

# Funkcja sprawdzająca czy plik istnieje
function file_exists() {
    if [ -f $1 ]; then
        echo 1
    else
        echo 0 >&2
    fi
}

# Funkcja łącząca i sortująca liczby
function merge_numbers() {
    uniq -s1 -d | sort -n
}

# Sprawdzanie czy pliki istnieją i przetwarzanie tych, które są poprawne
count=0
for file in "$@"; do
    if file_exists $file; then
        count=$((count + 1))
        echo "$file:" > temp.txt
        while IFS= read -r line; do
            echo $line >> temp.txt
        done < $file
        merge_numbers >> result.txt
    fi
done

# Sprawdzanie czy wszystkie poprawne pliki zostały przetworzone
if [ $count -eq 0 ]; then
    echo "Nie ma żadnego poprawnego pliku." >&2
    exit 5
elif [ $count -eq 1 ]; then
    echo "Plik: $1 został przetworzony."
else
    echo "Pliki: $@ zostały przetworzone."
fi

# Usuwanie tymczasowych plików
rm temp.txt result.txt
