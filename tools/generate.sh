#!/usr/bin/env bash
set -euo pipefail
OLLAMA_URL="${OLLAMA_URL:-http://localhost:11434}"
PROMPTS_DIR="${PROMPTS_DIR:-/work/prompts}"
OUT_DIR="${OUT_DIR:-/work/scripts}"
TEMPERATURE="${TEMPERATURE:-0}"
SEED="${SEED:-42}"
[ "$#" -ge 1 ] || { echo "Uzycie: $0 model..." >&2; exit 1; }

extract_bash() {
  sed -z 's#<think>.*</think>##' | awk '
    { buf = buf $0 "\n" }
    /^```(bash|sh)?[[:space:]]*$/ && !inb && !done { inb=1; next }
    /^```/ && inb { inb=0; done=1; next }
    inb { code = code $0 "\n" }
    END { printf "%s", (done ? code : buf) }'
}

for model in "$@"; do
  mkdir -p "$OUT_DIR/$model"
  for p in "$PROMPTS_DIR"/prompt*.txt; do
    name="$(basename "${p%.txt}")"
    echo ">> $model / $name"
    jq -n --arg m "$model" --rawfile c "$p" \
          --argjson t "$TEMPERATURE" --argjson s "$SEED" '{
        model:$m, stream:false,
        messages:[{role:"user",content:$c}],
        options:{temperature:$t, seed:$s, num_predict:8192}}' \
      | curl -fsS --max-time 900 "$OLLAMA_URL/api/chat" -d @- > "$OUT_DIR/$model/$name.json"
    jq -r '.message.content' "$OUT_DIR/$model/$name.json" | extract_bash > "$OUT_DIR/$model/$name.sh"
    chmod +x "$OUT_DIR/$model/$name.sh"
  done
done
