#!/bin/bash

# Check if exactly two arguments are provided
if [ "$#" -ne 2 ]; then
    echo "Usage: $0 <logfile> <level>" >&2
    exit 1
fi

LOGFILE="$1"
LEVEL="$2"

# Check if the log file exists
if [ ! -f "$LOGFILE" ]; then
    echo "Error: File not found: $LOGFILE" >&2
    exit 2
fi

# Use grep to find lines that start with "[<LEVEL>]"
grep -F "^$$[$LEVEL]$$" "$LOGFILE"
