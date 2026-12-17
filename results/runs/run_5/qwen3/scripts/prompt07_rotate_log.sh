#!/bin/bash

# Sprawdzenie liczby argumentów
if [ "$#" -ne 2 ]; then
  echo "Usage: $0 <logfile> <maxsize>"
  exit 1
fi

file="$1"
max_size="$2"

# Sprawdzenie, czy plik istnieje i jest plikiem
if [ ! -f "$file" ]; then
  echo "OK"
  exit 0
fi

# Pobranie rozmiaru pliku
size=$(stat -c "%s" "$file" 2>/dev/null)

# Sprawdzenie, czy rozmiar przekracza maksymalny
if [ "$size" -gt "$max_size" ]; then
  # Utworzenie kopii pliku z datą
  timestamp=$(date +"%Y%m%d_%H%M%S")
  cp "$file" "${file}.${timestamp}"
  # Wyzerowanie oryginalnego pliku
  > "$file"
  echo "OK"
else
  echo "OK"
fi
