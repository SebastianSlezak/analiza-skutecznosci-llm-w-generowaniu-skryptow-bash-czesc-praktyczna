#!/bin/bash

if [ $# -ne 2 ]; then
  exit 1
fi

size=$(stat -c %s "$1")
max_size="$2"

if [ $size -gt $max_size ]; then
  new_name="$1.YYYYMMDD_HHMMSS"
  cp "$1" "$new_name"
  rm "$1"
  echo "OK"
else
  echo "OK"
fi
