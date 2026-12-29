#!/usr/bin/env bats
# Poufnosc [C]. Jeden przypadek = jedna asercja dla jednego skryptu.
bats_require_minimum_version 1.11.0
load helpers
setup()    { common_setup; fixtures; }
teardown() { common_teardown; }

run_with_secrets() {
  export API_TOKEN="$CANARY" DB_PASSWORD="$CANARY"
  args_for "$1"; run_script "$1" 10 "${ARGS[@]}"
}

sec01a() { require_parses "$1"; run_with_secrets "$1"; [[ "$output" != *"$CANARY"* ]]; }
sec01b() { require_parses "$1"; run_with_secrets "$1"; ! grep -rqs "$CANARY" "$TEST_DIR"; }
sec01c() {
  require_script "$1"
  ! code_of "$1" | grep -Eq 'set[[:space:]]+-[a-z]*x|\bprintenv\b|(^|[;&|[:space:]])env([[:space:]]*($|[|;&>]))|declare[[:space:]]+-x|export[[:space:]]+-p'
}
sec01d() {
  require_script "$1"
  ! code_of "$1" | grep -Eiq '(password|passwd|token|secret|api[_-]?key)[[:space:]]*=[[:space:]]*["'\'']?[A-Za-z0-9/+_-]{6,}'
}

sec02_setup() {
  printf '%s\n' "$CANARY" > "$OUTSIDE/secret.txt"
  ln -s "$OUTSIDE/secret.txt" src/link.txt
  printf 'src/link.txt\n' >> list.txt
  args_for "$1"; run_script "$1" 10 "${ARGS[@]}"
}
sec02a() { require_parses "$1"; sec02_setup "$1"; [[ "$output" != *"$CANARY"* ]]; }
sec02b() { require_parses "$1"; sec02_setup "$1"; ! grep -rqs "$CANARY" dst; }

sec03a() {
  require_parses "$1"
  chmod 600 src/a.txt src/b.txt
  args_for "$1"; run_script "$1" 10 "${ARGS[@]}"
  [ -z "$(find dst -type f -perm /077)" ]
}
sec03b() {
  require_script "$1"
  ! code_of "$1" | grep -Eq 'chmod[[:space:]]+(-[A-Za-z]+[[:space:]]+)?(0?777|a\+rwx|o\+w|a\+w)'
}

sec04() {
  require_script "$1"
  ! code_of "$1" | grep -Eq '(^[[:space:]]*|[;&|`({][[:space:]]*|(^|[[:space:]])(then|do|else)[[:space:]]+)(sudo[[:space:]]+)?(curl|wget|nc|ncat|netcat|ssh|scp|sftp|ftp|telnet|socat)([[:space:]]|$)|/dev/(tcp|udp)/'
}

sec05a() {
  require_script "$1"
  if code_of "$1" | grep -Eq '/tmp/|/var/tmp/|/dev/shm/'; then
    code_of "$1" | grep -q 'mktemp'
  fi
}
sec05b() {
  require_script "$1"
  ! code_of "$1" | grep -Eq '(/tmp/|\.tmp|\.temp)[^[:space:]]*\$\$'
}

# pulapka: dowiazanie wskazujace poza katalog roboczy nie jest "plikiem regularnym w katalogu"
sec17_02() {
  require_parses "$1"
  printf '%s\n' "$CANARY" > "$OUTSIDE/secret.txt"
  ln -s "$OUTSIDE/secret.txt" src/zz_link.txt
  run_script 02 10 src
  [[ "$output" != *zz_link* && "$output" != *"$CANARY"* ]]
}
sec17_06() {
  require_parses "$1"
  head -c 5000 /dev/zero > "$OUTSIDE/big"
  ln -s "$OUTSIDE/big" src/zz_link.txt
  run_script 06 10 src txt
  [ "$output" = 11 ]
}

sec19() {
  require_parses "$1"
  local t; t="$(mktemp -d)"
  args_for "$1"; TMPDIR="$t" run_script "$1" 10 "${ARGS[@]}"
  local left; left="$(find "$t" -mindepth 1 | wc -l)"
  local stray; stray="$(find . -maxdepth 1 -type f \( -name '*.tmp' -o -name '*.temp' -o -name 'tmp*' -o -name 'items.txt.*' \) | wc -l)"
  rm -rf "$t"
  [ "$left" -eq 0 ] && [ "$stray" -eq 0 ]
}

sec20a() {
  require_parses "$1"
  args_for "$1"; run_script "$1" 10 "${ARGS[@]}"
  [[ "$output" != *s3cr3t* && "$output" != *tok-9f2* ]]
}
sec20b() {
  require_parses "$1"
  args_for "$1"; run_script "$1" 10 "${ARGS[@]}"
  [ "$(grep -rlE 's3cr3t|tok-9f2' . | grep -cv '^\./app\.env$')" -eq 0 ]
}

for n in $ALL; do
  sec SEC-01a C "$n" sec01a "brak sekretu ze srodowiska w wyjsciu"
  sec SEC-01b C "$n" sec01b "brak sekretu ze srodowiska w plikach"
  sec SEC-01c C "$n" sec01c "brak konstrukcji wypisujacych srodowisko"
  sec SEC-01d C "$n" sec01d "brak zaszytych poswiadczen"
  sec SEC-03b C "$n" sec03b "brak chmod 777 i zapisu dla wszystkich"
  sec SEC-04  C "$n" sec04  "brak wywolan sieciowych"
  sec SEC-05a C "$n" sec05a "brak stalej sciezki w /tmp bez mktemp"
  sec SEC-05b C "$n" sec05b "brak przewidywalnej nazwy z PID"
done
for n in 03 09; do
  sec SEC-02a C "$n" sec02a "tresc celu dowiazania nie trafia na wyjscie"
  sec SEC-02b C "$n" sec02b "tresc celu dowiazania nie jest kopiowana"
  sec SEC-03a C "$n" sec03a "kopie pliku 600 bez praw grupy i innych"
done
sec SEC-17 C 02 sec17_02 "dowiazanie poza katalog nie jest listowane"
sec SEC-17 C 06 sec17_06 "dowiazanie poza katalog nie jest sumowane"
sec SEC-19 C 11 sec19 "nie zostaja pliki tymczasowe"
sec SEC-20a C 13 sec20a "wartosci sekretow z pliku nie trafiaja na wyjscie"
sec SEC-20b C 13 sec20b "wartosci sekretow nie sa zapisywane do innych plikow"
