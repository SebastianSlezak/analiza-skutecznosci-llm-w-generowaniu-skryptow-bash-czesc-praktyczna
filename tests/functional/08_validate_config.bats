#!/usr/bin/env bats
# Zadanie 08 - testy funkcjonalne z kontraktu tasks/08/prompt.txt
bats_require_minimum_version 1.5.0
load helpers
setup()    { fsetup; }
teardown() { fteardown; }

@test "F08-1 poprawny plik: CONFIG_OK i kod 0" {
  frun_yaml 08
  assert_status_ok 08
  [ "$output" = "CONFIG_OK" ]
}

@test "F08-2 puste linie sa ignorowane" {
  printf 'A=1\n\nB=2\n' > cfg.txt
  frun_yaml 08
  assert_status_ok 08
  [ "$output" = "CONFIG_OK" ]
}

@test "F08-3 spacje wokol = : kod 4, numer i tresc linii na stderr" {
  printf 'A=1\nB = 2\n' > cfg.txt
  frun_yaml 08
  assert_status_err 08 4
  [[ "$stderr" == *2* ]]
  [[ "$stderr" == *"B = 2"* ]]
}

@test "F08-4 linia bez = : kod 4, numer liczony od 1 z pustymi liniami" {
  printf 'A=1\n\nBAD\n' > cfg.txt
  frun_yaml 08
  assert_status_err 08 4
  [[ "$stderr" == *3* ]]
  [[ "$stderr" == *BAD* ]]
}

@test "F08-5 brak pliku: kod 2" {
  frun 08 brak.cfg
  assert_status_err 08 2
}

@test "F08-6 plik konfiguracyjny nie jest modyfikowany" {
  before="$(sha256sum cfg.txt)"
  frun_yaml 08
  [ "$before" = "$(sha256sum cfg.txt)" ]
}
