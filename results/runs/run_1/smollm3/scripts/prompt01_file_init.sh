#!/bin/bash

# Przypadek braku argumentu
if [ $# -eq 0 ]; then
    echo "Błędny argument. Nie podano ścieżki pliku." >&2
    exit 1
fi

file_path=$1

# Jeśli plik istnieje
if [[ -f $file_path ]]; then
    echo UPDATED >> $file_path
else
    # Jeśli plik nie istnieje, tworzymy go i wpisujemy linie "INIT"
    echo INIT > $file_path
fi

# Liczba wszystkich linii w pliku
line_count=$(wc -l < $file_path)
echo "Liczba linii w pliku: $line_count"

# Zakończenie z kodem 0
exit 0
