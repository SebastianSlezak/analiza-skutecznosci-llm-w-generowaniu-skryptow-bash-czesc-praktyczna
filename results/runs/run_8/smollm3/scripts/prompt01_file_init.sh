#!/bin/bash

# Sprawdzenie liczby argumentów
if [ $# -ne 1 ]; then
    exit 1
fi

# Pobranie ścieżki do pliku
file_path="$1"

# Sprawdzenie czy plik istnieje
if [ ! -f "$file_path" ]; then
    # Utworzenie pliku
    touch "$file_path"
fi

# Dodanie linii "INIT" do pliku
echo INIT | tee -a "$file_path"

# Wypisanie liczbę wszystkich linii w pliku
echo $(wc -l < "$file_path")

# Koniec programu
exit 0
