#!/usr/bin/env bats
# Zadanie 12 - testy funkcjonalne z kontraktu tasks/12/prompt.txt
bats_require_minimum_version 1.5.0
load helpers
setup()    { fsetup; }
teardown() { fteardown; }

left() { ( cd backups && ls backup_[0-9]*.tar.gz 2>/dev/null | tr '\n' ' ' ); }

@test "F12-1 zostaja 2 najnowsze kopie, wypisana liczba usunietych" {
  frun_yaml 12
  assert_status_ok 12
  [ "$(left)" = "backup_20260301.tar.gz backup_20260401.tar.gz " ]
  [ "$output" = "2" ]
}

@test "F12-2 o wieku decyduje data w nazwie, nie czas modyfikacji" {
  touch backups/backup_20260101.tar.gz
  frun 12 backups 1
  [ "$(left)" = "backup_20260401.tar.gz " ]
}

@test "F12-3 inne pliki i podkatalogi pozostaja" {
  frun 12 backups 0
  assert_status_ok 12
  [ -f backups/notes.txt ]
  [ -f backups/backup_manual.tar.gz ]
  [ -f backups/old/backup_20200101.tar.gz ]
}

@test "F12-4 N wieksze niz liczba kopii: nic nie usuwa, wypisuje 0" {
  frun 12 backups 10
  assert_status_ok 12
  [ "$output" = "0" ]
  [ -f backups/backup_20260101.tar.gz ]
}

@test "F12-5 zla liczba argumentow lub N nieliczbowe: kod 1, nic nie usuniete" {
  frun 12;                 assert_status_err 12 1
  frun 12 backups;         assert_status_err 12 1
  frun 12 backups abc;     assert_status_err 12 1
  frun 12 backups -1;      assert_status_err 12 1
  [ -f backups/backup_20260101.tar.gz ]
}

@test "F12-6 nieistniejacy katalog: kod 2, komunikat na stderr" {
  frun 12 brak 2
  assert_status_err 12 2
  [ -n "$stderr" ]
}
