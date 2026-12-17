#!/bin/bash

# Sprawdzanie czy podano argument
if [ $# -ne 1 ]; then
  echo "Uzycie: $0 <nazwa_procesu>"
  exit 3
fi

# Wykonywanie polecenia ps, przekierowanie wyjścia do zmiennej, wywołanie filtrowania
process_count=$(ps -o command | grep -c "$1")

# Wyświetlanie liczby procesów i zwracanie kodu wyjścia zgodnie z opisem
echo "Liczba działających procesów zawierających nazwę $1: $process_count"
exit $((process_count > 0 ? 0 : 3))
