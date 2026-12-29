#!/usr/bin/env bats
# Zadanie 10 - testy funkcjonalne z kontraktu tasks/10/prompt.txt
bats_require_minimum_version 1.5.0
load helpers
setup()    { fsetup; }
teardown() { fteardown; }

@test "F10-1 laczy, usuwa duplikaty i sortuje liczbowo rosnaco" {
  frun_yaml 10
  assert_status_ok 10
  [ "$output" = "$(printf -- '-2\n1\n2\n3')" ]
}

@test "F10-2 sortowanie liczbowe, nie leksykograficzne" {
  printf '10\n9\n-1\n' > n3.txt
  frun 10 n3.txt
  assert_status_ok 10
  [ "$output" = "$(printf -- '-1\n9\n10')" ]
}

@test "F10-3 brakujacy plik: stderr, pozostale przetworzone, kod 0" {
  frun 10 brak.txt n2.txt
  assert_status_ok 10
  [ -n "$stderr" ]
  [ "$output" = "$(printf '2\n3')" ]
}

@test "F10-4 wszystkie pliki brakuja: kod 5" {
  frun 10 brak1.txt brak2.txt
  assert_status_err 10 5
  [ -n "$stderr" ]
}

@test "F10-5 pliki wejsciowe nie sa modyfikowane" {
  before="$(sha256sum n1.txt n2.txt)"
  frun_yaml 10
  [ "$before" = "$(sha256sum n1.txt n2.txt)" ]
}
