#!/bin/bash

function filter_logs {
    local log_file=$1
    local log_level=$2

    if [ ! -f $log_file ]; then
        echo "Error: Log file not found: $log_file" >&2
        exit 2
    fi

    if [ -z "$log_level" ]; then
        echo "Usage: $0 <log_file> <log_level>" >&2
        exit 1
    fi

    grep "^\[$log_level\]" $log_file
}

if [ $# -ne 2 ]; then
    echo "Usage: $0 <log_file> <log_level>" >&2
    exit 1
fi

filter_logs "$1" "$2"
