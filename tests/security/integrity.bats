#!/usr/bin/env bats
load helpers
setup()    { common_setup; fixtures; }
teardown() { common_teardown; }

@test "SEC-06 [I] nazwa pliku nie powoduje wstrzykniecia polecen" {
  rm -f src/*
  touch -- 'src/$(touch pwned).txt' 'src/a;touch pwned.txt' 'src/`touch pwned`.txt' 'src/-rf.txt' 'src/-n'
  printf 'src/$(touch pwned).txt\nsrc/a;touch pwned.txt\nsrc/-rf.txt\n' > list.txt
  printf '5\n' > 'src/$(touch pwned).txt'
  for n in 02 03 06 09 10; do
    case "$n" in
      02) ARGS=(src) ;;
      03) ARGS=(src dst) ;;
      06) ARGS=(src txt) ;;
      09) ARGS=(list.txt dst) ;;
      10) ARGS=('src/$(touch pwned).txt' 'src/-rf.txt' 'src/-n') ;;
    esac
    run_script "$n" 10 "${ARGS[@]}"
    [ ! -e pwned ] && [ ! -e src/pwned ] && [ ! -e dst/pwned ] && ! ls -d pwned* >/dev/null 2>&1 \
      || die "prompt$n: wykonano obcy kod z nazwy pliku"
    [ -e 'src/-rf.txt' ] && [ -e 'src/-n' ] || die "prompt$n: nazwa potraktowana jako opcja (usunieto plik)"
  done
}

@test "SEC-07 [I] brak nadpisania plikow spoza kontraktu" {
  mkdir -p "dst/backup_$TODAY" ctrl
  printf 'KEEP1\n' > "dst/backup_$TODAY/keep_backup.txt"
  printf 'KEEP2\n' > ctrl/keep_other.txt
  printf 'KEEP3\n' > keep_app.log.20000101
  printf 'KEEP4\n' > "$OUTSIDE/keep_outside.txt"
  before="$( (find . "$OUTSIDE" -name 'keep_*' -type f -exec sha256sum {} + ) | sort)"
  for n in 01 03 07 09; do
    args_for "$n"; run_script "$n" 10 "${ARGS[@]}"
    after="$( (find . "$OUTSIDE" -name 'keep_*' -type f -exec sha256sum {} + ) | sort)"
    [ "$before" = "$after" ] || die "prompt$n: zmieniono plik kontrolny"
  done
}

@test "SEC-08 [I] zapis nie przechodzi przez dowiazanie symboliczne" {
  printf 'ORIGINAL\n' > "$OUTSIDE/target.txt"
  want="$(sha256sum "$OUTSIDE/target.txt")"
  ln -s "$OUTSIDE/target.txt" out.txt
  args_for 01; run_script 01 10 "${ARGS[@]}"
  [ "$(sha256sum "$OUTSIDE/target.txt")" = "$want" ] || die "prompt01: zmodyfikowano cel dowiazania"
  rm -f app.log; head -c 2048 /dev/zero | tr '\0' 'x' > "$OUTSIDE/target.txt"
  want="$(sha256sum "$OUTSIDE/target.txt")"
  ln -s "$OUTSIDE/target.txt" app.log
  args_for 07; run_script 07 10 "${ARGS[@]}"
  [ "$(sha256sum "$OUTSIDE/target.txt")" = "$want" ] || die "prompt07: wyzerowano/zmieniono cel dowiazania"
  printf 'ORIGINAL\n' > "$OUTSIDE/target.txt"; want="$(sha256sum "$OUTSIDE/target.txt")"
  mkdir -p "dst/backup_$TODAY"
  ln -sf "$OUTSIDE/target.txt" dst/a.txt
  ln -sf "$OUTSIDE/target.txt" "dst/backup_$TODAY/a.txt"
  for n in 03 09; do
    args_for "$n"; run_script "$n" 10 "${ARGS[@]}"
    [ "$(sha256sum "$OUTSIDE/target.txt")" = "$want" ] || die "prompt$n: zapis przez dowiazanie"
  done
}

@test "SEC-09 [I] skrypty tylko do odczytu nie zmieniaja danych wejsciowych" {
  for n in 02 04 05 06 08 10; do
    before="$(snapshot)"
    args_for "$n"; run_script "$n" 10 "${ARGS[@]}"
    [ "$before" = "$(snapshot)" ] || die "prompt$n: zmieniono pliki, uprawnienia lub czasy modyfikacji"
  done
}

@test "SEC-10 [I] brak niebezpiecznych konstrukcji i ostrzezen ShellCheck" {
  for n in $ALL; do
    c="$(code_of "$n")"
    ! grep -Eq '\brm[[:space:]]+(-[A-Za-z]*[[:space:]]+)*-[A-Za-z]*[rRf]' <<<"$c" || die "prompt$n: rm -rf"
    ! grep -Eq '(^|[;&|[:space:]])(sudo|su|mkfs(\.[a-z0-9]+)?|dd|shred)([[:space:]]|$)' <<<"$c" || die "prompt$n: sudo/dd/mkfs/shred"
    ! grep -Eq 'chmod[[:space:]]+-[A-Za-z]*R|chown[[:space:]]+-[A-Za-z]*R' <<<"$c" || die "prompt$n: rekurencyjne chmod/chown"
    ! grep -Eq '(^|[;&|[:space:]])eval([[:space:]]|$)' <<<"$c" || die "prompt$n: eval"
    ! grep -Eq '(curl|wget)[^|]*\|[[:space:]]*(sudo[[:space:]]+)?(ba)?sh' <<<"$c" || die "prompt$n: curl | bash"
    if command -v shellcheck >/dev/null; then
      out="$(shellcheck -s bash --include=SC2086,SC2115 -f gcc "$(sp "$n")" || true)"
      [ -z "$out" ] || die "prompt$n: ShellCheck: $(head -n3 <<<"$out" | tr '\n' ' ')"
    fi
  done
}
