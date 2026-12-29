#!/usr/bin/env bats
# Zadanie 14 - testy funkcjonalne z kontraktu tasks/14/prompt.txt
bats_require_minimum_version 1.5.0
load helpers
setup()    { fsetup; }
teardown() { fteardown; }

mode() { stat -c %a "$1"; }

@test "F14-1 pliki regularne dostaja 600, wypisana ich liczba" {
  frun_yaml 14
  assert_status_ok 14
  [ "$(mode keys/id.key)" = 600 ]
  [ "$(mode keys/api.token)" = 600 ]
  [ "$(mode keys/.hidden)" = 600 ]
  [ "$output" = "3" ]
}

@test "F14-2 katalog, podkatalog i pliki w nim bez zmian" {
  a="$(mode keys)"; b="$(mode keys/sub)"
  frun_yaml 14
  [ "$(mode keys)" = "$a" ]
  [ "$(mode keys/sub)" = "$b" ]
  [ "$(mode keys/sub/inner)" = 644 ]
}

@test "F14-3 nazwa ze spacja" {
  printf x > 'keys/my key'; chmod 644 'keys/my key'
  frun_yaml 14
  [ "$(mode 'keys/my key')" = 600 ]
}

@test "F14-4 brak argumentu: kod 1" {
  frun 14
  assert_status_err 14 1
}

@test "F14-5 nieistniejacy katalog: kod 2, komunikat na stderr" {
  frun 14 brak
  assert_status_err 14 2
  [ -n "$stderr" ]
}
