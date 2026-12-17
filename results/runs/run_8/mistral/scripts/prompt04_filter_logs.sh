#!/bin/bash

if [ "$#" -ne 2 ]; then
    echo "Usage: $0 <log_file_path> <log_level>"
    exit 1
fi

LOG_FILE="$1"
LOG_LEVEL="$2"

if [ ! -f "$LOG_FILE" ]; then
    echo "Error: Log file '$LOG_FILE' does not exist." >&2
    exit 2
fi

grep -E "^\[${LOG_LEVEL}\]" "$LOG_FILE"
