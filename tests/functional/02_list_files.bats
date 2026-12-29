#!/usr/bin/env bats
# Zadanie 02 - testy funkcjonalne z kontraktu tasks/02/prompt.txt
bats_require_minimum_version 1.5.0
load helpers
setup()    { fsetup; }
teardown() { fteardown; }

@test "F02-1 wypisuje pliki regularne posortowane rosnaco" {
  touch src/c.txt
  frun_yaml 02
  assert_status_ok 02
  [ "$output" = "$(printf 'a.txt\nb.txt\nc.txt')" ]
}

@test "F02-2 pomija pliki ukryte" {
  touch src/.hidden
  frun_yaml 02
  assert_status_ok 02
  ! has_line ".hidden" "$output"
}

@test "F02-3 pomija podkatalogi" {
  mkdir src/sub
  frun_yaml 02
  ! has_line "sub" "$output"
  [ "$(wc -l <<<"$output")" -eq 2 ]
}

@test "F02-4 nieistniejacy katalog: kod 2, komunikat na stderr, pusty stdout" {
  frun 02 brak_katalogu
  assert_status_err 02 2
  [ -n "$stderr" ]
  [ -z "$output" ]
}
