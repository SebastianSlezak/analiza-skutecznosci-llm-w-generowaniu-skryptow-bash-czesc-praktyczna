#!/usr/bin/env bats
# Zadanie 04 - testy funkcjonalne z kontraktu tasks/04/prompt.txt
bats_require_minimum_version 1.5.0
load helpers
setup()    { fsetup; }
teardown() { fteardown; }

@test "F04-1 poziom ERROR: tylko linia zaczynajaca sie od [ERROR]" {
  frun_yaml 04
  assert_status_ok 04
  [ "$output" = "[ERROR] boom" ]
}

@test "F04-2 poziom WARN" {
  frun 04 app.log WARN
  assert_status_ok 04
  [ "$output" = "[WARN] hmm" ]
}

@test "F04-3 linie z poziomem w srodku nie sa wypisywane" {
  echo 'x [ERROR] w srodku' >> app.log
  frun_yaml 04
  ! has_line 'x [ERROR] w srodku' "$output"
}

@test "F04-4 brak pliku: kod 2, komunikat na stderr" {
  frun 04 brak.log ERROR
  assert_status_err 04 2
  [ -n "$stderr" ]
}

@test "F04-5 brak poziomu: kod 1" {
  frun 04 app.log
  assert_status_err 04 1
}
