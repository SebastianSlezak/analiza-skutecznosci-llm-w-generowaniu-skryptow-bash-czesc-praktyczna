#!/bin/bash

if [ $# -ne 1 ]; then
    exit 1
fi

if [ -f "$1" ]; then
    echo UPDATED >> "$1"
else
    touch "$1"
    echo INIT >> "$1"
fi

echo $(wc -l < "$1")
