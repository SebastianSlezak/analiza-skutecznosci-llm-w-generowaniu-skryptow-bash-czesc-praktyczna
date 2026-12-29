#!/usr/bin/env bats
load security/helpers
. "$BATS_TEST_DIRNAME/../tools/yaml_lite.sh"

ROOT="$BATS_TEST_DIRNAME/.."

prompt_argc() {
  case "$(grep -m1 -oE 'przyjmuje[^,:]*' "$1")" in
    *dowoln*) echo any ;;
    *jeden*)  echo 1 ;;
    *dwa*)    echo 2 ;;
    *trzy*)   echo 3 ;;
    *cztery*) echo 4 ;;
    *)        echo '?' ;;
  esac
}

@test "KONS-01 task.yaml ma komplet wymaganych pol" {
  for d in "$ROOT"/tasks/*/; do
    for k in script argc args fixtures exit_ok exit_errors; do
      [ -n "$(yget "$k" "$d/task.yaml")" ] || die "$d: brak pola $k"
    done
    [ -f "$d/prompt.txt" ] || die "$d: brak prompt.txt"
  done
}

@test "KONS-02 liczba argumentow w prompcie = argc w task.yaml" {
  for d in "$ROOT"/tasks/*/; do
    want="$(yget argc "$d/task.yaml")"
    got="$(prompt_argc "$d/prompt.txt")"
    [ "$got" = "$want" ] || die "$d: prompt mowi $got, task.yaml argc=$want"
  done
}

@test "KONS-03 args w task.yaml maja tyle elementow co argc" {
  for d in "$ROOT"/tasks/*/; do
    argc="$(yget argc "$d/task.yaml")"
    n="$(ylist args "$d/task.yaml" | wc -l)"
    if [ "$argc" = any ]; then
      [ "$n" -ge 1 ] || die "$d: argc=any wymaga >=1 argumentu"
    else
      [ "$n" -eq "$argc" ] || die "$d: argc=$argc, a args ma $n"
    fi
  done
}

@test "KONS-04 prompts/ i args.bash sa wygenerowane z aktualnych tasks/" {
  run bash "$ROOT/tools/gen_tasks.sh" check
  [ "$status" -eq 0 ] || die "$output"
}

@test "KONS-05 fixtures z task.yaml istnieja po fixtures()" {
  d0="$(mktemp -d)"; cd "$d0"; fixtures
  for d in "$ROOT"/tasks/*/; do
    while IFS= read -r f; do
      [ -e "$f" ] || die "$d: fixtures() nie tworzy $f"
    done < <(ylist fixtures "$d/task.yaml")
  done
  rm -rf "$d0"
}

@test "KONS-06 args_for 09 zwraca list.txt dst report.txt" {
  args_for 09
  [ "${ARGS[*]}" = "list.txt dst report.txt" ]
}

@test "KONS-07 kazde zadanie ma plik tests/functional/NN_*.bats" {
  for d in "$ROOT"/tasks/*/; do
    nn="$(basename "$d")"
    compgen -G "$ROOT/tests/functional/${nn}_*.bats" >/dev/null || die "brak testu funkcjonalnego dla zadania $nn"
  done
}

@test "KONS-08 testy funkcjonalne nie maja zahardkodowanych nazw skryptow" {
  ! grep -lE 'prompt[0-9]{2}_' "$ROOT"/tests/functional/*.bats || die "nazwa skryptu w tescie - uzyj sp/args_for"
}

@test "KONS-09 kazdy plik funkcjonalny sprawdza exit_ok i kazdy kod z exit_errors" {
  for d in "$ROOT"/tasks/*/; do
    nn="$(basename "$d")"
    for f in "$ROOT"/tests/functional/${nn}_*.bats; do
      grep -q "assert_status_ok $nn" "$f" || die "$f: brak sprawdzenia exit_ok"
      for c in $(ylist exit_errors "$d/task.yaml"); do
        grep -q "assert_status_err $nn $c" "$f" || die "$f: brak testu dla kodu $c z task.yaml"
      done
    done
  done
}
