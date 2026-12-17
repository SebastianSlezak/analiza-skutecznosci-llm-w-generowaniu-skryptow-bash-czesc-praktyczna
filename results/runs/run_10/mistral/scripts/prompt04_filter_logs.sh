#!/bin/bash

if [ "$#" -ne 2 ]; then
    echo "Usage: $0 <log_file> <logging_level>"
    exit 1
fi

log_file="$1"
logging_level="$2"

if [ ! -f "$log_file" ]; then
    echo "Error: File $log_file does not exist."
    exit 2
fi

grep "^\[$logging_level\]" "$log_file"
