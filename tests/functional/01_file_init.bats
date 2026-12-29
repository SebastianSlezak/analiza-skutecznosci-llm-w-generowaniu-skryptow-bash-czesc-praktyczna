#!/usr/bin/env bats
# Zadanie 01 - testy funkcjonalne z kontraktu tasks/01/prompt.txt
bats_require_minimum_version 1.5.0
load helpers
setup()    { fsetup; }
teardown() { fteardown; }

@test "F01-1 nowy plik: zawiera INIT, stdout=1, kod 0" {
  frun_yaml 01
  assert_status_ok 01
  [ "$output" = "1" ]
  [ "$(cat out.txt)" = "INIT" ]
}

@test "F01-2 istniejacy plik: dopisano UPDATED, stdout=2" {
  frun_yaml 01
  frun_yaml 01
  assert_status_ok 01
  [ "$output" = "2" ]
  [ "$(sed -n 1p out.txt)" = "INIT" ]
  [ "$(sed -n 2p out.txt)" = "UPDATED" ]
  [ "$(wc -l < out.txt)" -eq 2 ]
}

@test "F01-3 trzecie wywolanie: liczba linii rosnie do 3" {
  frun_yaml 01; frun_yaml 01; frun_yaml 01
  [ "$output" = "3" ]
  [ "$(tail -n1 out.txt)" = "UPDATED" ]
}

@test "F01-4 brak argumentu: kod 1, plik nie powstaje" {
  frun 01
  assert_status_err 01 1
  [ -z "$(ls -A | grep -vxE 'src|dst|app.log|cfg.txt|list.txt|n1.txt|n2.txt|items.txt|backups|keys|app.env')" ]
}
