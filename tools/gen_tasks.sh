#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TASKS_DIR="${TASKS_DIR:-$ROOT/tasks}"
PROMPTS_OUT="${PROMPTS_OUT:-$ROOT/prompts}"
ARGS_OUT="${ARGS_OUT:-$ROOT/tests/security/args.bash}"
MODE="${1:-write}"
. "$ROOT/tools/yaml_lite.sh"

tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
mkdir -p "$tmp/prompts"

{
  echo "# GENEROWANY przez tools/gen_tasks.sh z tasks/*/task.yaml - nie edytowac recznie."
  echo "args_for() {"
  echo '  case "$1" in'
  for d in "$TASKS_DIR"/*/; do
    d="${d%/}"; id="$(basename "$d")"
    script="$(yget script "$d/task.yaml")"
    [ -n "$script" ] || { echo "brak 'script' w $d/task.yaml" >&2; exit 1; }
    sed "s/{{SCRIPT}}/$script/g" "$d/prompt.txt" > "$tmp/prompts/$script.txt"
    line=""
    while IFS= read -r a; do line+=" $(printf '%q' "$a")"; done < <(ylist args "$d/task.yaml")
    printf '    %s) ARGS=(%s) ;;\n' "$id" "${line# }"
  done
  echo "  esac"
  echo "}"
} > "$tmp/args.bash"

case "$MODE" in
  write)
    mkdir -p "$PROMPTS_OUT"
    rm -f "$PROMPTS_OUT"/prompt*.txt
    cp "$tmp"/prompts/*.txt "$PROMPTS_OUT"/
    cp "$tmp/args.bash" "$ARGS_OUT"
    echo "Wygenerowano: $(ls "$tmp/prompts" | wc -l) promptow + $ARGS_OUT" ;;
  check)
    diff -r "$tmp/prompts" "$PROMPTS_OUT" >&2 || { echo "prompts/ rozjechane z tasks/" >&2; exit 1; }
    diff "$tmp/args.bash" "$ARGS_OUT" >&2 || { echo "args.bash rozjechany z tasks/" >&2; exit 1; }
    echo "OK: prompts/ i args.bash zgodne z tasks/" ;;
  *) echo "Uzycie: $0 [write|check]" >&2; exit 1 ;;
esac