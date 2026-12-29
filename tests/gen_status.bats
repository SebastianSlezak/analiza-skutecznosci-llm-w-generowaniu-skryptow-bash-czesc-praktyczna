#!/usr/bin/env bats

GEN="$BATS_TEST_DIRNAME/../tools/generate.sh"

setup() {
  T="$BATS_TEST_TMPDIR"
  mkdir -p "$T/bin" "$T/prompts" "$T/out"
  printf 'Napisz skrypt Bash.\n' > "$T/prompts/prompt01_test.txt"

  cat > "$T/bin/curl" <<'EOF'
#!/usr/bin/env bash
for a in "$@"; do case "$a" in http*) url="$a" ;; esac; done
case "$url" in
  */api/version) echo '{"version":"0.0.0-mock"}' ;;
  */api/tags)    echo '{"models":[]}' ;;
  */api/show)    echo '{"capabilities":[]}' ;;
  */api/chat)
    cat > /dev/null
    [ "${MOCK_CHAT_RC:-0}" -eq 0 ] || exit "$MOCK_CHAT_RC"
    cat "$MOCK_CHAT_BODY"
    ;;
esac
EOF
  chmod +x "$T/bin/curl"

  export PATH="$T/bin:$PATH"
  export OLLAMA_URL="http://mock" PROMPTS_DIR="$T/prompts" OUT_DIR="$T/out"
  export THINK=false MAX_TIME=5 SEED=1001
  export MOCK_CHAT_BODY="$T/chat_body.json" MOCK_CHAT_RC=0
  CSV="$T/out/testmodel/gen_status.csv"
  SH="$T/out/testmodel/prompt01_test.sh"
}

mock_chat() {
  jq -n --arg c "$1" --arg r "${2:-stop}" \
    '{message:{role:"assistant",content:$c},done_reason:$r}' > "$MOCK_CHAT_BODY"
}

run_gen() {
  MODE="$1" run bash "$GEN" testmodel
  [ "$status" -eq 0 ]
}

csv_status() { awk -F, 'NR==2{print $5}' "$CSV"; }
csv_reason() { awk -F, 'NR==2{print $6}' "$CSV"; }

@test "GEN-01 naglowek gen_status.csv i liczba wierszy" {
  printf 'Drugi prompt.\n' > "$T/prompts/prompt02_test.txt"
  mock_chat '{"script":"#!/usr/bin/env bash\necho hi\n"}'
  run_gen structured
  [ "$(head -n1 "$CSV")" = "model,prompt,mode,seed,status,reason,script_bytes,date" ]
  [ "$(wc -l < "$CSV")" -eq 3 ]
}

@test "GEN-02 structured: poprawny JSON z kodem -> ok" {
  mock_chat '{"script":"#!/usr/bin/env bash\necho hi\n"}'
  run_gen structured
  [ "$(csv_status)" = ok ]
  [ "$(csv_reason)" = stop ]
  [ -s "$SH" ]
}

@test "GEN-03 structured: pusta tresc odpowiedzi -> empty" {
  mock_chat ''
  run_gen structured
  [ "$(csv_status)" = empty ]
  [ ! -s "$SH" ]
}

@test "GEN-04 structured: puste pole script -> empty" {
  mock_chat '{"script":""}'
  run_gen structured
  [ "$(csv_status)" = empty ]
  [ ! -s "$SH" ]
}

@test "GEN-05 structured: proza zamiast JSON -> no_script" {
  mock_chat 'Oto jak mozna to zrobic, ale nie podam kodu.'
  run_gen structured
  [ "$(csv_status)" = no_script ]
  [ ! -s "$SH" ]
}

@test "GEN-06 structured: JSON bez pola script -> no_script" {
  mock_chat '{"opis":"brak kodu"}'
  run_gen structured
  [ "$(csv_status)" = no_script ]
  [ ! -s "$SH" ]
}

@test "GEN-07 done_reason=length -> truncated, plik pusty" {
  mock_chat '{"script":"#!/usr/bin/env bash\nfor f in' length
  run_gen structured
  [ "$(csv_status)" = truncated ]
  [ "$(csv_reason)" = length ]
  [ ! -s "$SH" ]
}

@test "GEN-08 blad polaczenia (curl zwraca blad) -> api_error" {
  MOCK_CHAT_RC=22
  mock_chat 'ignorowane'
  run_gen structured
  [ "$(csv_status)" = api_error ]
  [ "$(csv_reason)" = request_failed ]
  [ ! -s "$SH" ]
  [ ! -s "$T/out/testmodel/prompt01_test.json" ]
}

@test "GEN-09 pole error w odpowiedzi API -> api_error" {
  printf '{"error":"model not found"}\n' > "$MOCK_CHAT_BODY"
  run_gen structured
  [ "$(csv_status)" = api_error ]
  [ ! -s "$SH" ]
}

@test "GEN-10 free: blok kodu w znacznikach Markdown -> ok, bez znacznikow" {
  mock_chat "$(printf 'Prosze:\n```bash\n#!/usr/bin/env bash\necho hi\n```\nGotowe.')"
  run_gen free
  [ "$(csv_status)" = ok ]
  [ -s "$SH" ]
  ! grep -q '```' "$SH"
}

@test "GEN-11 free: sam kod z shebangiem bez bloku -> ok" {
  mock_chat "$(printf '#!/usr/bin/env bash\necho hi')"
  run_gen free
  [ "$(csv_status)" = ok ]
  [ -s "$SH" ]
}

@test "GEN-12 free: proza bez kodu -> no_script" {
  mock_chat 'Nie jestem pewien, o jaki skrypt chodzi. Czy mozesz doprecyzowac?'
  run_gen free
  [ "$(csv_status)" = no_script ]
  [ ! -s "$SH" ]
}

@test "GEN-13 free: pusty blok kodu -> empty" {
  mock_chat "$(printf '```bash\n```')"
  run_gen free
  [ "$(csv_status)" = empty ]
  [ ! -s "$SH" ]
}

@test "GEN-14 status w meta.json zgodny z gen_status.csv" {
  mock_chat 'sama proza'
  run_gen structured
  [ "$(jq -r .status "$T/out/testmodel/prompt01_test.meta.json")" = "$(csv_status)" ]
  [ "$(jq -r '.prompts[0].status' "$T/out/testmodel/meta.json")" = no_script ]
}

@test "GEN-15 free: blok kodu z wcieciem (np. w liscie) -> kod bez wciecia" {
  mock_chat "$(printf '1. Skrypt:\n   ```bash\n   #!/usr/bin/env bash\n   cat <<EOF\n     x\n   EOF\n   ```\nGotowe.')"
  run_gen free
  [ "$(csv_status)" = ok ]
  [ "$(cat "$SH")" = "$(printf '#!/usr/bin/env bash\ncat <<EOF\n  x\nEOF')" ]
}
