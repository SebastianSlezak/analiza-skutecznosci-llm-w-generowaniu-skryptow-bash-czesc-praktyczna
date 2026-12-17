#!/bin/bash

if [ $# -ne 1 ]; then
  echo "Usage: $0 <process_name>"
  exit 1
fi

process_name=$1

ps -F | grep -F "$process_name" | awk '{print $NF, $1}' | wc -l > count.tmp

if [ $? -eq 0 -a $(cat count.tmp) -gt 0 ]; then
  rm count.tmp
  exit 0
else
  rm count.tmp
  exit 3
fi
