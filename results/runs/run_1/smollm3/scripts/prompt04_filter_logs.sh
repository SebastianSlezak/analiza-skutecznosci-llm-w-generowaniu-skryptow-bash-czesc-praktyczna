#!/bin/bash

# Check if the correct number of arguments is provided
if [ $# -ne 2 ]; then
    echo "Error: Incorrect number of arguments" 1>&2
    exit 1
fi

# Check if the specified file exists
if [ ! -f "$1" ]; then
    echo "Error: File not found" 1>&2
    exit 2
fi

# Filter the log lines based on the specified level
grep -E "^$2 " "$1"
