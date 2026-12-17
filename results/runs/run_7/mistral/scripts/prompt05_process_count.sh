#!/bin/bash

if [ -z "$1" ]; then
  echo "Wymagany jest jeden argument - nazwa procesu"
  exit 3
fi

process_count=$(ps aux | grep -c "$1")

if [ $process_count -gt 0 ]; then
  ps aux | grep "$1" | grep -v grep | awk '{print $2}'
  exit 0
else
  echo "Nie znaleziono żadnego procesu o nazwie: $1"
  exit 3
fi
