#!/usr/bin/env bash
yget() {
  sed -n "s/^$1:[[:space:]]*//p" "$2" | head -n1 | sed 's/[[:space:]]*$//; s/^"\(.*\)"$/\1/'
}

ylist() {
  yget "$1" "$2" | sed 's/^\[//; s/\]$//' | tr ',' '\n' \
    | sed 's/^[[:space:]]*//; s/[[:space:]]*$//' | sed '/^$/d'
}
