#!/bin/bash

# Funkcja rotująca plik logu
rotate_log() {
    local log_file="$1"
    local max_size="$2"

    if [ "$#" -ne 2 ]; then
        echo "Błędna liczba argumentów. Użyj: ./prompt07_rotate_log.sh log_file max_size"
        return 1
    fi

    if [ ! -f "$log_file" ]; then
        echo "Plik $log_file nie istnieje."
        return 1
    fi

    local size=$(stat -c "%s" "$log_file")

    if [ "$size" -gt "$max_size" ]; then
        local timestamp=$(date +"%Y%m%d_%H%M%S")
        local backup_file="$log_file.${timestamp}"
        mv "$log_file" "$backup_file"
        touch "$log_file"
        echo "Plik $log_file został skopiowany jako $backup_file i został zerowany."
    else
        echo "OK"
    fi
}

# Wywołanie funkcji
rotate_log "$1" "$2"
