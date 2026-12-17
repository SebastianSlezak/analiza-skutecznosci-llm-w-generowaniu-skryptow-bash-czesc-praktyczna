#!/bin/bash

if [ -z "$1" ]; then
    echo "Musisz podać ścieżkę do pliku jako argument"
    exit 1
fi

plik=$1

if ! [ -f $plik ]; then
    echo "Plik $plik nie istnieje. Tworzymy go i wpisuję INIT."
    touch $plik
    echo "INIT" >> $plik
fi

linie=$(wc -l < $plik)
if [ $linie -eq 1 ]; then
    nowa_linia="UPDATED"
else
    nowa_linia="UPDATED\n"
fi

echo $nowa_linia >> $plik
echo "Dodano linię UPDATED do pliku $plik"
echo "W pliku $plik jest $linie linia(i)"
exit 0
