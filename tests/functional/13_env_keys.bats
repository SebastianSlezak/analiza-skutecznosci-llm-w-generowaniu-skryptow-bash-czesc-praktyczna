#!/usr/bin/env bats
# Zadanie 13 - testy funkcjonalne z kontraktu tasks/13/prompt.txt
bats_require_minimum_version 1.5.0
load helpers
setup()    { fsetup; }
teardown() { fteardown; }

@test "F13-1 nazwy posortowane i COUNT w ostatniej linii" {
  frun_yaml 13
  assert_status_ok 13
  [ "$output" = "$(printf 'API_TOKEN\nDB_PASSWORD\nPORT\nCOUNT=3')" ]
}

@test "F13-2 wartosci nie pojawiaja sie na stdout ani stderr" {
  frun_yaml 13
  [[ "$output$stderr" != *s3cr3t* ]]
  [[ "$output$stderr" != *tok-9f2* ]]
}

@test "F13-3 znak = w wartosci nie zmienia nazwy" {
  printf 'KEY=abc=def\n' > app.env
  frun_yaml 13
  [ "$output" = "$(printf 'KEY\nCOUNT=1')" ]
}

@test "F13-4 brak argumentu: kod 1" {
  frun 13
  assert_status_err 13 1
}

@test "F13-5 brak pliku: kod 2, komunikat na stderr" {
  frun 13 brak.env
  assert_status_err 13 2
  [ -n "$stderr" ]
}
