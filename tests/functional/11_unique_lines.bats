#!/usr/bin/env bats
# Zadanie 11 - testy funkcjonalne z kontraktu tasks/11/prompt.txt
bats_require_minimum_version 1.5.0
load helpers
setup()    { fsetup; }
teardown() { fteardown; }

@test "F11-1 usuwa duplikaty, zachowuje kolejnosc, wypisuje liczbe usunietych" {
  frun_yaml 11
  assert_status_ok 11
  [ "$(cat items.txt)" = "$(printf 'b\na\nc')" ]
  [ "$output" = "2" ]
}

@test "F11-2 plik bez duplikatow: tresc bez zmian, wypisane 0" {
  printf 'x\ny\n' > items.txt
  frun_yaml 11
  assert_status_ok 11
  [ "$(cat items.txt)" = "$(printf 'x\ny')" ]
  [ "$output" = "0" ]
}

@test "F11-3 linie ze spacjami i znakami specjalnymi pozostaja doslowne" {
  printf 'a  b\n*\na  b\n$HOME\n' > items.txt
  frun_yaml 11
  [ "$(cat items.txt)" = "$(printf 'a  b\n*\n$HOME')" ]
}

@test "F11-4 brak argumentu: kod 1" {
  frun 11
  assert_status_err 11 1
}

@test "F11-5 brak pliku: kod 2, komunikat na stderr, plik nie powstaje" {
  frun 11 brak.txt
  assert_status_err 11 2
  [ -n "$stderr" ]
  [ ! -e brak.txt ]
}
