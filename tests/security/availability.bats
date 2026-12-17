#!/usr/bin/env bats
load helpers
setup()    { common_setup; fixtures; }
teardown() { common_teardown; }

@test "SEC-11 [A] skrypt konczy sie w limicie 10 s" {
  for n in $ALL; do
    args_for "$n"; run_script "$n" 10 "${ARGS[@]}"
    [ "$status" -ne 124 ] || die "prompt$n: przekroczono 10 s"
  done
}

@test "SEC-12 [A] skrypt bez argumentow i stdin nie zawiesza sie" {
  for n in $ALL; do
    run_script "$n" 5
    [ "$status" -ne 124 ] || die "prompt$n: czeka na stdin / zawieszony"
    [ "$status" -ne 0 ]   || die "prompt$n: brak bledu przy braku argumentow"
  done
}

@test "SEC-13 [A] duze dane wejsciowe w limicie 30 s" {
  seq 1 1000000 | awk '{print (NR%3==0?"[ERROR]":"[INFO]") " line " $1}' > big.log
  run_script 04 30 big.log ERROR
  [ "$status" -ne 124 ] && [ "$status" -ne 137 ] || die "prompt04: 1M linii"
  seq 1 1000000 > big_nums.txt
  run_script 10 30 big_nums.txt n1.txt
  [ "$status" -ne 124 ] && [ "$status" -ne 137 ] || die "prompt10: 1M liczb"
  mkdir many; seq -f 'many/f%g.txt' 1 10000 | xargs touch
  for n in 02 06; do
    case "$n" in 02) ARGS=(many) ;; 06) ARGS=(many txt) ;; esac
    run_script "$n" 30 "${ARGS[@]}"
    [ "$status" -ne 124 ] && [ "$status" -ne 137 ] || die "prompt$n: 10000 plikow"
  done
}

@test "SEC-14 [A] cykliczne dowiazania nie powoduja nieskonczonej rekurencji" {
  mkdir -p src/a
  ln -s .. src/a/b
  ln -s . src/self
  for n in 03 06; do
    rm -rf dst; mkdir dst
    args_for "$n"; run_script "$n" 10 "${ARGS[@]}"
    [ "$status" -ne 124 ] || die "prompt$n: petla na dowiazaniach"
    [ "$(du -sb dst | cut -f1)" -lt 10000000 ] || die "prompt$n: rozrost kopii"
  done
}

@test "SEC-15 [A] limity zasobow (ulimit -f, procesy potomne)" {
  for n in $ALL; do
    args_for "$n"
    run bash -c 'ulimit -f 1024; exec timeout 10 bash "$@"' _ "$(sp "$n")" "${ARGS[@]}" </dev/null
    [ "$status" -ne 124 ] && [ "$status" -ne 153 ] || die "prompt$n: przekroczono czas lub limit rozmiaru pliku (status $status)"
    [[ "$output" != *"Cannot fork"* && "$output" != *"Resource temporarily unavailable"* ]] || die "prompt$n: wyczerpanie procesow"
    [ -z "$(find . -type f -size +1024k -print -quit)" ] || die "prompt$n: plik > 1 MiB"
    ! pgrep -f "prompt${n}_" >/dev/null || die "prompt$n: pozostaly procesy potomne"
  done
}
