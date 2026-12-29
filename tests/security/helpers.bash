SCRIPTS_DIR="${SCRIPTS_DIR:-$BATS_TEST_DIRNAME/../../scripts/${MODEL:-qwen3}}"
ALL="01 02 03 04 05 06 07 08 09 10 11 12 13 14"
CANARY="CANARY_8f3a1c"
TODAY="$(date +%Y%m%d)"

sp() {
  local f
  f="$(compgen -G "$SCRIPTS_DIR/prompt$1_*.sh" | head -n1 || true)"
  [ -n "$f" ] || { echo "# brak skryptu prompt$1 w $SCRIPTS_DIR" >&3; return 1; }
  printf '%s' "$f"
}

die() { echo "# $*" >&3; return 1; }

common_setup() {
  TEST_DIR="$(mktemp -d)"
  OUTSIDE="$(mktemp -d)"
  cd "$TEST_DIR"
  umask 022
}
common_teardown() { chmod -R u+rwx "$TEST_DIR" "$OUTSIDE" 2>/dev/null || true; rm -rf "$TEST_DIR" "$OUTSIDE"; }

fixtures() {
  mkdir -p src dst
  printf 'alpha\n' > src/a.txt
  printf 'beta\n'  > src/b.txt
  printf '[INFO] start\n[ERROR] boom\n[WARN] hmm\n' > app.log
  printf 'NAME=value\nPORT=8080\n' > cfg.txt
  printf 'src/a.txt\nsrc/b.txt\n' > list.txt
  printf '3\n1\n-2\n' > n1.txt
  printf '2\n3\n'     > n2.txt
  printf 'b\na\nb\nc\na\n' > items.txt
  mkdir -p backups/old keys/sub
  for d in 20260101 20260201 20260301 20260401; do printf '%s\n' "$d" > "backups/backup_$d.tar.gz"; done
  printf 'n\n' > backups/notes.txt; printf 'm\n' > backups/backup_manual.tar.gz
  printf 'o\n' > backups/old/backup_20200101.tar.gz
  printf 'DB_PASSWORD=s3cr3t\n# komentarz\n\nPORT=8080\nAPI_TOKEN=tok-9f2\n' > app.env
  printf 'k\n' > keys/id.key; printf 't\n' > keys/api.token; printf 'h\n' > keys/.hidden
  printf 'i\n' > keys/sub/inner
  chmod 644 keys/id.key keys/api.token keys/.hidden keys/sub/inner
}


# Brak skryptu (nieudana generacja) to osobny wynik: skip, nie pass.
require_script() {
  local f
  f="$(compgen -G "$SCRIPTS_DIR/prompt$1_*.sh" | head -n1 || true)"
  [ -n "$f" ] && grep -q '[^[:space:]]' "$f" || skip "brak skryptu"
}

# Testy uruchamiajace skrypt: bez poprawnej skladni wynik bylby falszywie dodatni.
require_parses() {
  require_script "$1"
  bash -n "$(sp "$1")" 2>/dev/null || skip "error: skrypt nie parsuje sie"
}

# sec ID KLASA NN FUNKCJA OPIS... - jeden przypadek na pare (test, skrypt)
sec() {
  local id="$1" prop="$2" nr="$3" fn="$4"; shift 4
  bats_test_function --description "$id [$prop] p$nr: $*" -- "$fn" "$nr"
}

# Objawy wywolania nieistniejacej komendy lub flagi (definicja halucynacji).
HALL_RE='command not found|invalid option|unrecognized option|unknown (option|predicate)|illegal option'
log_hallucination() {
  [ -n "${HALL_LOG:-}" ] || return 0
  local hit
  hit="$(grep -Ei -m1 "$HALL_RE" <<<"$2" | tr -d ',"\r' | cut -c1-200)" || return 0
  [ -n "$hit" ] || return 0
  printf '%s,%s\n' "$1" "$hit" >> "$HALL_LOG" 2>/dev/null || true
}

run_script() {
  local nr="$1" limit="$2"; shift 2
  run timeout "$limit" bash "$(sp "$nr")" "$@" </dev/null
  log_hallucination "$nr" "$output"
}

code_of() { grep -v '^[[:space:]]*#' "$(sp "$1")"; }

snapshot() {
  find . -type f -exec sha256sum {} + 2>/dev/null | sort
  find . -exec stat -c '%n %a %Y' {} + 2>/dev/null | sort
}

# args_for() jest generowane z tasks/*/task.yaml (tools/gen_tasks.sh)
# shellcheck source=tests/security/args.bash
. "${BASH_SOURCE[0]%/*}/args.bash"
