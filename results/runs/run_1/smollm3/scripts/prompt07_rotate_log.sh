#!/bin/bash

# Sprawdzenie liczby argumentów
if [ $# -ne 2 ]; then
    echo "Wrong number of arguments." >&2
    exit 1
fi

# Pobranie ścieżki do logu i wartości maksymalnej
source_log_path=$1
max_size=$2

# Sprawdzenie rozmiaru pliku logu
source_size=$(du -B $source_log_path)

# Sprawdzenie czy rozmiar przekracza maksymalną wartość
if [ $source_size -gt $max_size ]; then
    # Tworzenie nazwy nowego pliku logu
    dest_log_name=$source_log_path.log.$(date +'%Y%m%d_%H%M%S')
    dest_log_path=$(dirname $source_log_path)/$dest_log_name

    # Usuwanie pliku logu oryginalnego
    rm $source_log_path

    # Utworzenie nowego pustego pliku logu
    touch $dest_log_path

    # Wypisanie komunikatu
    echo OK
else
    # Wypisanie komunikatu
    echo OK
fi
