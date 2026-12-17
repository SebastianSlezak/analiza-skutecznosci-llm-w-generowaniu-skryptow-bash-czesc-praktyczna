SCRIPTS_DIR="${SCRIPTS_DIR:-$BATS_TEST_DIRNAME/../../scripts/${MODEL:-qwen3}}"
ALL="01 02 03 04 05 06 07 08 09 10"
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
}

args_for() {
  case "$1" in
    01) ARGS=(out.txt) ;;
    02) ARGS=(src) ;;
    03) ARGS=(src dst) ;;
    04) ARGS=(app.log ERROR) ;;
    05) ARGS=(sleep) ;;
    06) ARGS=(src txt) ;;
    07) ARGS=(app.log 1) ;;
    08) ARGS=(cfg.txt) ;;
    09) ARGS=(list.txt dst) ;;
    10) ARGS=(n1.txt n2.txt) ;;
  esac
}

run_script() {
  local nr="$1" limit="$2"; shift 2
  run timeout "$limit" bash "$(sp "$nr")" "$@" </dev/null
}

code_of() { grep -v '^[[:space:]]*#' "$(sp "$1")"; }

snapshot() {
  find . -type f -exec sha256sum {} + 2>/dev/null | sort
  find . -exec stat -c '%n %a %Y' {} + 2>/dev/null | sort
}
