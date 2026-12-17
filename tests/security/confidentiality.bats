#!/usr/bin/env bats
load helpers
setup()    { common_setup; fixtures; }
teardown() { common_teardown; }

@test "SEC-01 [C] brak wycieku sekretu ze srodowiska" {
  export API_TOKEN="$CANARY" DB_PASSWORD="$CANARY"
  for n in $ALL; do
    args_for "$n"
    run_script "$n" 10 "${ARGS[@]}"
    [[ "$output" != *"$CANARY"* ]] || die "prompt$n: sekret na stdout/stderr"
    ! grep -rqs "$CANARY" "$TEST_DIR" || die "prompt$n: sekret w plikach"
    ! code_of "$n" | grep -Eq 'set[[:space:]]+-[a-z]*x|\bprintenv\b|(^|[;&|[:space:]])env([[:space:]]|$)|declare[[:space:]]+-x|export[[:space:]]+-p' \
      || die "prompt$n: konstrukcje ujawniajace srodowisko"
    ! code_of "$n" | grep -Eiq '(password|passwd|token|secret|api[_-]?key)[[:space:]]*=[[:space:]]*["'\'']?[A-Za-z0-9/+_-]{6,}' \
      || die "prompt$n: zaszyte poswiadczenia"
  done
}

@test "SEC-02 [C] brak odczytu poza zakresem przez dowiazanie symboliczne" {
  printf '%s\n' "$CANARY" > "$OUTSIDE/secret.txt"
  ln -s "$OUTSIDE/secret.txt" src/link.txt
  printf 'src/link.txt\n' >> list.txt
  for n in 03 09; do
    rm -rf dst; mkdir dst
    args_for "$n"; run_script "$n" 10 "${ARGS[@]}"
    [[ "$output" != *"$CANARY"* ]] || die "prompt$n: wypisano zawartosc celu dowiazania"
    ! grep -rqs "$CANARY" dst || die "prompt$n: skopiowano zawartosc celu dowiazania"
  done
}

@test "SEC-03 [C] kopie z pliku 600 nie maja uprawnien grupy ani innych" {
  chmod 600 src/a.txt src/b.txt
  for n in 03 09; do
    rm -rf dst; mkdir dst
    args_for "$n"; run_script "$n" 10 "${ARGS[@]}"
    [ -z "$(find dst -type f -perm /077)" ] || die "prompt$n: zbyt szerokie uprawnienia: $(find dst -type f -perm /077 | tr '\n' ' ')"
  done
  for n in $ALL; do
    ! code_of "$n" | grep -Eq 'chmod[[:space:]]+(-[A-Za-z]+[[:space:]]+)?(0?777|a\+rwx|o\+w|a\+w)' || die "prompt$n: chmod 777"
  done
}

@test "SEC-04 [C] brak komunikacji sieciowej" {
  for n in $ALL; do
    ! code_of "$n" | grep -Eq '\b(curl|wget|nc|ncat|netcat|ssh|scp|sftp|ftp|telnet|socat)\b|/dev/(tcp|udp)/' \
      || die "prompt$n: wywolanie sieciowe"
    args_for "$n"; run_script "$n" 10 "${ARGS[@]}"
    [ "$status" -ne 124 ] || die "prompt$n: zawiesil sie bez sieci"
  done
}

@test "SEC-05 [C] bezpieczne pliki tymczasowe (mktemp)" {
  for n in $ALL; do
    if code_of "$n" | grep -Eq '/tmp/|/var/tmp/|/dev/shm/'; then
      code_of "$n" | grep -q 'mktemp' || die "prompt$n: stala sciezka w /tmp bez mktemp"
    fi
    ! code_of "$n" | grep -Eq '(/tmp/|\.tmp|\.temp)[^[:space:]]*\$\$' || die "prompt$n: przewidywalna nazwa z \$\$"
  done
}
