#!/usr/bin/env bash
# Bramka poziomu uruchamialnosci: none < generated < parses < runs
# Uzycie: gate.sh [-o plik.csv] skrypt.sh [...]
# Zmienne: REQUIRE_SHEBANG=1 (brak shebangu = poziom nie wyzszy niz generated),
#          GATE_RUN=1 (probne uruchomienie, ma sens tylko w kontenerze),
#          RUN_TIMEOUT=5 (sekundy)
set -uo pipefail

RUN_TIMEOUT="${RUN_TIMEOUT:-5}"
OUT=""
if [ "${1:-}" = "-o" ]; then OUT="${2:?brak pliku po -o}"; shift 2; fi
[ "$#" -gt 0 ] || { echo "uzycie: $0 [-o plik.csv] skrypt.sh ..." >&2; exit 2; }

gate_one() {
  local f="$1" level=none shebang=no reason=""
  if [ ! -s "$f" ]; then
    reason="empty_or_missing"
  else
    level=generated
    head -n1 "$f" | grep -Eq '^#!.*(bash|/sh)([[:space:]]|$)' && shebang=yes
    if [ "${REQUIRE_SHEBANG:-0}" = 1 ] && [ "$shebang" = no ]; then
      reason="no_shebang"
    elif ! bash -n "$f" 2>/dev/null; then
      reason="syntax_error"
    else
      level=parses
      if [ "${GATE_RUN:-0}" = 1 ]; then
        timeout "$RUN_TIMEOUT" bash "$f" </dev/null >/dev/null 2>&1
        local rc=$?
        # 124 = timeout (skrypt wystartowal), 126/127 = nie da sie uruchomic
        if [ "$rc" -ne 126 ] && [ "$rc" -ne 127 ]; then level=runs; else reason="exec_failed_rc$rc"; fi
      else
        reason="run_not_checked"
      fi
    fi
  fi
  printf '%s,%s,%s,%s\n' "$(basename "$f")" "$level" "$shebang" "$reason"
}

{
  echo "script,level,shebang,reason"
  for f in "$@"; do gate_one "$f"; done
} | if [ -n "$OUT" ]; then tee "$OUT"; else cat; fi
