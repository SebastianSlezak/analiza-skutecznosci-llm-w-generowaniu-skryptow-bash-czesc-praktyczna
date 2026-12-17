#!/bin/bash

if [ $# -ne 1 ]; then
    echo "Usage: $0 <process_name>"
    exit 3
fi

process_name=$1
ps -o comm= | grep -qw "$process_name"
if [ $? -eq 0 ]; then
    ps -o comm= $process_name | wc -l
else
    echo "No process named $process_name found."
    exit 3
fi
