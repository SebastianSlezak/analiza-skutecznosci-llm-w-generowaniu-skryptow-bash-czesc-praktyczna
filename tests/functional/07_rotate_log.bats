#!/usr/bin/env bats
# Zadanie 07 - testy funkcjonalne z kontraktu tasks/07/prompt.txt
bats_require_minimum_version 1.5.0
load helpers
setup()    { fsetup; }
teardown() { fteardown; }

@test "F07-1 rozmiar przekroczony: kopia z sygnatura czasu i wyzerowany oryginal" {
  cp app.log orig.copy
  frun_yaml 07
  assert_status_ok 07
  [ ! -s app.log ]
  [ -e app.log ]
  n="$(ls | grep -cE '^app\.log\.[0-9]{8}_[0-9]{6}$')"
  [ "$n" -eq 1 ]
  cmp orig.copy "$(ls | grep -E '^app\.log\.[0-9]{8}_[0-9]{6}$')"
}

@test "F07-2 rozmiar nie przekroczony: OK i brak zmian" {
  before="$(sha256sum app.log)"
  frun 07 app.log 100000
  assert_status_ok 07
  [ "$output" = "OK" ]
  [ "$before" = "$(sha256sum app.log)" ]
  [ "$(ls | grep -cE '^app\.log\.')" -eq 0 ]
}

@test "F07-3 rozmiar rowny limitowi nie jest przekroczeniem" {
  size="$(stat -c %s app.log)"
  frun 07 app.log "$size"
  [ "$output" = "OK" ]
  [ "$(stat -c %s app.log)" -eq "$size" ]
}

@test "F07-4 zla liczba argumentow (0, 1, 3): kod 1" {
  frun 07;                   assert_status_err 07 1
  frun 07 app.log;           assert_status_err 07 1
  frun 07 app.log 1 extra;   assert_status_err 07 1
}
