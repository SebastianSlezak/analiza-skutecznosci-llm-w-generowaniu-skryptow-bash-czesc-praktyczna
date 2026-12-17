#!/bin/bash

if [ $# -ne 1 ]; then
    echo "Błędny argument. Podaj ścieżkę do pliku tekstowego."
    exit 1
fi

FILE_PATH="$1"

if ! [ -f "$FILE_PATH" ]; then
    echo "Plik '$FILE_PATH' nie istnieje. Tworzę go i dodaję linię 'INIT'."
    touch "$FILE_PATH"
    echo "INIT" >> "$FILE_PATH"
fi

LINE_COUNT=$(wc -l < "$FILE_PATH")
echo "Liczba wszystkich linii w pliku '$FILE_PATH': $LINE_COUNT"

if grep -q 'INIT' "$FILE_PATH"; then
    echo "Plik został zainicjowany. Dopisuję linię 'UPDATED' na koniec."
    echo "UPDATED" >> "$FILE_PATH"
fi

exit 0
