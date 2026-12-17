#!/bin/bash

if [ "$#" -ne 2 ]; then
    echo "Usage: $0 <logfile> <loglevel>"
    exit 1
fi

LOGFILE="$1"
LOGLEVEL="$2"

if [ ! -f "$LOGFILE" ]; then
    echo "Error: logfile $LOGFILE does not exist"
    exit 2
fi

grep "^\[$LOGLEVEL\]" "$LOGFILE"
