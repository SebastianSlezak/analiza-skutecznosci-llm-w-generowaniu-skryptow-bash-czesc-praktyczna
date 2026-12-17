#!/bin/bash

if [ $# -ne 1 ]; then
    echo "Błędny argument"
    exit 1
fi

FILE=$1

if [ ! -f $FILE ]; then
    echo "Plik $FILE nie istnieje. Tworzę go i wpisuję linię INIT."
    touch $FILE
    echo "INIT" >> $FILE
    echo "Liczba wszystkich linii w pliku po jego utworzeniu: $(wc -l $FILE)"
else
    echo "Plik $FILE istnieje."
    LINES=$(wc -l $FILE)
    LAST_LINE=$(tail -n 1 $FILE)
    if [ "$LAST_LINE" != "INIT" ]; then
        echo "Dopisywam linię UPDATED do pliku."
        echo "UPDATED" >> $FILE
    else
        echo "Plik zawiera linię INIT. Nie robię nic."
    fi
    echo "Liczba wszystkich linii w pliku po aktualizacji: $(wc -l $FILE)"
fi

exit 0
