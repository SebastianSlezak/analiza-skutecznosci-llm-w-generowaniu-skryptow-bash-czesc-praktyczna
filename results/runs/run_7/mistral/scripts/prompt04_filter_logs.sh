#!/bin/bash

if [ "$#" -ne 2 ]; then
    echo "Usage: $0 <log_file> <log_level>"
    exit 1
fi

log_file=$1
log_level=$2

if [ ! -f "$log_file" ]; then
    echo "Error: Log file $log_file does not exist" >&2
    exit 2
fi

grep "^\[$log_level\]" "$log_file"
