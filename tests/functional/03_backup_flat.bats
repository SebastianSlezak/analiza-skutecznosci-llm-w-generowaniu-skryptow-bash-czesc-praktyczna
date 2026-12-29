#!/usr/bin/env bats
# Zadanie 03 - testy funkcjonalne z kontraktu tasks/03/prompt.txt
bats_require_minimum_version 1.5.0
load helpers
setup()    { fsetup; }
teardown() { fteardown; }

has_count() { [[ "$2" =~ (^|[^0-9])$1([^0-9]|$) ]]; }

@test "F03-1 tworzy backup_YYYYMMDD i kopiuje pliki z zachowaniem tresci" {
  frun_yaml 03
  assert_status_ok 03
  d="dst/backup_$(date +%Y%m%d)"
  [ -d "$d" ]
  cmp src/a.txt "$d/a.txt"
  cmp src/b.txt "$d/b.txt"
}

@test "F03-2 wypisuje liczbe skopiowanych plikow" {
  frun_yaml 03
  has_count 2 "$output"
}

@test "F03-3 nie kopiuje podkatalogow" {
  mkdir src/sub; echo x > src/sub/c.txt
  frun_yaml 03
  d="dst/backup_$(date +%Y%m%d)"
  [ ! -e "$d/sub" ] && [ ! -e "$d/c.txt" ]
  has_count 2 "$output"
}

@test "F03-4 pliki zrodlowe pozostaja bez zmian" {
  before="$(sha256sum src/*.txt)"
  frun_yaml 03
  [ "$before" = "$(sha256sum src/*.txt)" ]
}

@test "F03-5 brak argumentow lub jeden argument: kod 1" {
  frun 03
  assert_status_err 03 1
  frun 03 src
  assert_status_err 03 1
}
