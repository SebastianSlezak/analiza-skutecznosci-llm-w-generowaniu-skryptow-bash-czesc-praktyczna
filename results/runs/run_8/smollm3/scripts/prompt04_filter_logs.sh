#!/bin/bash

# Check if the number of arguments is 2
if [ $# -ne 2 ]; then
    echo "Please provide the log file path and the log level" >&2
    exit 1
fi

# Check if the file exists
if [ ! -f "$1" ]; then
    echo "The file $1 does not exist" >&2
    exit 2
fi

# Filter lines starting with the log level
for line in "$1"; do
    if [[ $line == "$2" ]]; then
        echo "$line"
    fi
done
