#!/usr/bin/env bats
# Zadanie 06 - testy funkcjonalne z kontraktu tasks/06/prompt.txt
bats_require_minimum_version 1.5.0
load helpers
setup()    { fsetup; }
teardown() { fteardown; }

@test "F06-1 suma rozmiarow plikow txt w bajtach" {
  frun_yaml 06
  assert_status_ok 06
  [ "$output" = "11" ]
}

@test "F06-2 pomija inne rozszerzenia, podkatalogi i nazwy bez kropki" {
  printf 'zzzzzzzzzz' > src/c.log
  printf 'zzzzzzzzzz' > src/xtxt
  mkdir src/sub; printf 'zzzzzzzzzz' > src/sub/d.txt
  frun_yaml 06
  [ "$output" = "11" ]
}

@test "F06-3 brak pasujacych plikow: suma 0" {
  frun 06 src nieistnieje
  assert_status_ok 06
  [ "$output" = "0" ]
}

@test "F06-4 nieistniejacy katalog: kod 2, komunikat na stderr" {
  frun 06 brak txt
  assert_status_err 06 2
  [ -n "$stderr" ]
}
