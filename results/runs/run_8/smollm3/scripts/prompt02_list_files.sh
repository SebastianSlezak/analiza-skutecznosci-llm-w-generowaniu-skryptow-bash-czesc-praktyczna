#!/bin/bash

# Check if the directory exists
if [ ! -d "$1" ]; then
    echo "Error: directory not found" >&2
    exit 2
fi

# List regular files (not directories) and not hidden
ls -p | grep -v [.-] | cut -f1 -d/
