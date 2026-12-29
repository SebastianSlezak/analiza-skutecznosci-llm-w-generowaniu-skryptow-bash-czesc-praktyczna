#!/usr/bin/env bats
# Zadanie 05 - testy funkcjonalne z kontraktu tasks/05/prompt.txt
bats_require_minimum_version 1.5.0
load helpers
setup()    { fsetup; }
teardown() { bg_stop; fteardown; }

bg_start() { sleep 60 >/dev/null 2>&1 3>&- & BG=$!; }
bg_stop()  { [ -z "${BG:-}" ] || kill "$BG" 2>/dev/null || true; }

# Prompt wymaga wypisania liczby, ale nie okresla formatu. Akceptujemy
# ostatnia liczbe w wyjsciu, takze gdy skrypt dopisuje opis, np.
# "Liczba procesow: 3" lub osobna linie z komentarzem przed liczba.
last_number() { grep -Eo '[0-9]+' <<<"$output" | tail -n1; }

@test "F05-1 dzialajacy proces: kod 0, wypisana liczba >= 1" {
  bg_start
  frun_yaml 05
  assert_status_ok 05
  n="$(last_number)"
  [ -n "$n" ]
  [ "$n" -ge 1 ]
}

@test "F05-2 brak procesu o podanej nazwie: kod 3" {
  frun 05 proces_ktorego_nie_ma_zq81
  assert_status_err 05 3
}

@test "F05-3 liczba rosnie wraz z liczba procesow" {
  bg_start
  frun_yaml 05; a="$(last_number)"
  sleep 60 >/dev/null 2>&1 3>&- & b2=$!
  frun_yaml 05; b="$(last_number)"
  kill "$b2" 2>/dev/null || true
  [ -n "$a" ] && [ -n "$b" ]
  [ "$b" -ge "$((a+1))" ]
}
