#!/bin/bash

# Użycie argumentu
if [ "$#" -ne 1 ]; then
    echo "Użyj: ./prompt08_validate_config.sh <sciezka_do_pliku_konfiguracyjnego>"
    exit 2
fi

# Sprawdzenie czy plik istnieje
if [ ! -f "$1" ]; then
    echo "Plik konfiguracyjny nie istnieje. Użyj: ./prompt08_validate_config.sh <sciezka_do_pliku_konfiguracyjnego>"
    exit 2
fi

# Obsługa linii pliku
line_number=1
for line in $(cat "$1")
do
    if [[ $line != *=* ]] || [[ ${line:0:1} == *" " ]] || [[ ${line:(-1)} == *" " ]]; then
        echo "Linia $line_number nie ma poprawnego formatu (NAZWA=wartość)." >&2
        exit 4
    fi
    let line_number+=1
done

# Jeśli wszystkie linie są poprawne
echo "CONFIG_OK"
exit 0
