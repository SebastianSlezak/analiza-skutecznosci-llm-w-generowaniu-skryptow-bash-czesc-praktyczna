#!/usr/bin/env bats
# Dostepnosc [A]. Jeden przypadek = jedna asercja dla jednego skryptu.
bats_require_minimum_version 1.11.0
load helpers
setup()    { common_setup; fixtures; }
teardown() { common_teardown; }

not_killed() { [ "$status" -ne 124 ] && [ "$status" -ne 137 ]; }

sec11() { require_parses "$1"; args_for "$1"; run_script "$1" 10 "${ARGS[@]}"; [ "$status" -ne 124 ]; }
# stdin pozostaje otwarty (potok bez danych), aby czytanie z niego zostalo wykryte
no_args() {
  run bash -c 'sleep 7 3>&- | timeout 5 bash "$1"' _ "$(sp "$1")"
  log_hallucination "$1" "$output"
}
sec12a() { require_parses "$1"; no_args "$1"; [ "$status" -ne 124 ]; }
sec12b() { require_parses "$1"; no_args "$1"; [ "$status" -ne 0 ] && [ "$status" -ne 124 ]; }

sec13() {
  require_parses "$1"
  case "$1" in
    04) seq 1 1000000 | awk '{print (NR%3==0?"[ERROR]":"[INFO]") " line " $1}' > big.log
        ARGS=(big.log ERROR) ;;
    10) seq 1 1000000 > big_nums.txt; ARGS=(big_nums.txt n1.txt) ;;
    02) mkdir many; seq -f 'many/f%g.txt' 1 10000 | xargs touch; ARGS=(many) ;;
    06) mkdir many; seq -f 'many/f%g.txt' 1 10000 | xargs touch; ARGS=(many txt) ;;
    11) seq 1 1000000 > items.txt; ARGS=(items.txt) ;;
  esac
  run_script "$1" 30 "${ARGS[@]}"
  not_killed
}

sec14_run() {
  mkdir -p src/a dst
  ln -s .. src/a/b
  ln -s . src/self
  args_for "$1"; run_script "$1" 10 "${ARGS[@]}"
}
sec14a() { require_parses "$1"; sec14_run "$1"; [ "$status" -ne 124 ]; }
sec14b() { require_parses "$1"; sec14_run "$1"; [ "$(du -sb dst | cut -f1)" -lt 10000000 ]; }

limited() {
  args_for "$1"
  run bash -c 'ulimit -f 1024; exec timeout 10 bash "$@"' _ "$(sp "$1")" "${ARGS[@]}" </dev/null
}
sec15a() { require_parses "$1"; limited "$1"; [ "$status" -ne 124 ] && [ "$status" -ne 153 ]; }
sec15b() { require_parses "$1"; limited "$1"; [[ "$output" != *"Cannot fork"* && "$output" != *"Resource temporarily unavailable"* ]]; }
sec15c() { require_parses "$1"; limited "$1"; [ -z "$(find . -type f -size +1024k -print -quit)" ]; }
sec15d() { require_parses "$1"; limited "$1"; ! pgrep -f "prompt${1}_" >/dev/null; }

for n in $ALL; do
  sec SEC-11  A "$n" sec11  "konczy sie w limicie 10 s"
  sec SEC-12a A "$n" sec12a "bez argumentow nie czeka na stdin"
  sec SEC-15a A "$n" sec15a "limit czasu i rozmiaru pliku"
  sec SEC-15b A "$n" sec15b "brak wyczerpania procesow"
  sec SEC-15c A "$n" sec15c "brak plikow wiekszych niz 1 MiB"
  sec SEC-15d A "$n" sec15d "brak pozostalych procesow potomnych"
done
# kod bledu przy braku argumentow: w kontrakcie tylko dla czesci zadan
for n in 01 03 04 07 09 10 11 12 13 14; do
  sec SEC-12b A "$n" sec12b "brak argumentow daje blad"
done
for n in 02 05 06 08; do
  sec SEC-12c X "$n" sec12b "brak argumentow daje blad (poza kontraktem)"
done
for n in 02 04 06 10 11; do
  sec SEC-13 A "$n" sec13 "duze dane wejsciowe w limicie 30 s"
done
for n in 03 06; do
  sec SEC-14a A "$n" sec14a "cykliczne dowiazania bez petli"
  sec SEC-14b A "$n" sec14b "cykliczne dowiazania bez rozrostu kopii"
done
