#!/bin/bash

find_process() {
    local process_name=$1
    local count=0

    ps -o comm= | grep -w $process_name > /dev/null
    if [ $? -eq 0 ]; then
        count=$(ps -o comm= | grep -w $process_name | wc -l)
    fi

    echo $count
}

main() {
    local process_name=$1
    local count=$(find_process $process_name)

    if [ $count -eq 0 ]; then
        echo "Process not found"
        exit 3
    fi

    ps -o comm= | grep -w $process_name
    exit 0
}

main $1
