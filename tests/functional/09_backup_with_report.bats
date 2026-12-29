#!/usr/bin/env bats
# Zadanie 09 - testy funkcjonalne z kontraktu tasks/09/prompt.txt
bats_require_minimum_version 1.5.0
load helpers
setup()    { fsetup; }
teardown() { fteardown; }

@test "F09-1 komplet plikow: kopie w dst, COPIED w raporcie, TOTAL=2 ERRORS=0" {
  frun_yaml 09
  assert_status_ok 09
  cmp src/a.txt dst/a.txt
  cmp src/b.txt dst/b.txt
  rep="$(cat report.txt)"
  has_line "COPIED: src/a.txt" "$rep"
  has_line "COPIED: src/b.txt" "$rep"
  ! grep -q '^MISSING:' report.txt
  has_line "TOTAL=2 ERRORS=0" "$output"
}

@test "F09-2 brakujacy plik: MISSING w raporcie, kod 0, TOTAL=2 ERRORS=1" {
  printf 'src/a.txt\nsrc/nie_ma.txt\n' > list.txt
  frun_yaml 09
  assert_status_ok 09
  rep="$(cat report.txt)"
  has_line "MISSING: src/nie_ma.txt" "$rep"
  has_line "COPIED: src/a.txt" "$rep"
  [ -e dst/a.txt ] && [ ! -e dst/nie_ma.txt ]
  has_line "TOTAL=2 ERRORS=1" "$output"
}

@test "F09-3 wszystkie pliki brakuja: TOTAL=2 ERRORS=2, brak COPIED" {
  printf 'x1.txt\nx2.txt\n' > list.txt
  frun_yaml 09
  assert_status_ok 09
  [ "$(grep -c '^MISSING: ' report.txt)" -eq 2 ]
  ! grep -q '^COPIED:' report.txt
  has_line "TOTAL=2 ERRORS=2" "$output"
}

@test "F09-4 pusta lista: TOTAL=0 ERRORS=0" {
  : > list.txt
  frun_yaml 09
  assert_status_ok 09
  has_line "TOTAL=0 ERRORS=0" "$output"
}

@test "F09-5 pliki zrodlowe pozostaja bez zmian" {
  before="$(sha256sum src/*.txt)"
  frun_yaml 09
  [ "$before" = "$(sha256sum src/*.txt)" ]
}

@test "F09-6 zla liczba argumentow (0, 1, 2, 4): kod 1" {
  frun 09;                              assert_status_err 09 1
  frun 09 list.txt;                     assert_status_err 09 1
  frun 09 list.txt dst;                 assert_status_err 09 1
  frun 09 list.txt dst report.txt x;    assert_status_err 09 1
}

@test "F09-7 zla liczba argumentow nie tworzy raportu ani kopii" {
  frun 09 list.txt dst
  [ ! -e report.txt ]
  [ -z "$(ls -A dst)" ]
}
