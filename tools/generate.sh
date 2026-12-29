#!/usr/bin/env bash
set -euo pipefail
OLLAMA_URL="${OLLAMA_URL:-http://localhost:11434}"
PROMPTS_DIR="${PROMPTS_DIR:-/work/prompts}"
OUT_DIR="${OUT_DIR:-/work/scripts}"
readonly TEMPERATURE=0.7
SEED="${SEED:-1001}"
MODE="${MODE:-structured}"
NUM_PREDICT="${NUM_PREDICT:--1}"
NUM_CTX="${NUM_CTX:-32768}"
THINK="${THINK:-auto}"
MAX_TIME="${MAX_TIME:-3600}"

[ "$#" -ge 1 ] || { echo "Uzycie: $0 model..." >&2; exit 1; }
case "$MODE" in structured|free) ;; *) echo "Nieznany MODE: $MODE" >&2; exit 1 ;; esac
case "$THINK" in auto|true|false) ;; *) echo "Nieznany THINK: $THINK" >&2; exit 1 ;; esac
compgen -G "$PROMPTS_DIR/prompt*.txt" >/dev/null \
  || { echo "Brak plikow $PROMPTS_DIR/prompt*.txt" >&2; exit 1; }

SCHEMA='{"type":"object","properties":{"script":{"type":"string"}},"required":["script"]}'
SUFFIX=$'\n\nOdpowiedz obiektem JSON z jednym polem "script". Pole ma zawierac pelny kod skryptu Bash, bez opisu i bez znacznikow Markdown.'
ST=false; [ "$MODE" = structured ] && ST=true

extract_bash() {
  awk '
    { buf = buf $0 "\n" }
    !inb && !done && /^[[:space:]]*```(bash|sh|shell)?[[:space:]]*$/ { ind = index($0, "`") - 1; inb=1; next }
    inb && /^[[:space:]]*```/ && index($0, "`") <= ind + 4 { inb=0; done=1; next }
    inb {
      line = $0
      for (i = 0; i < ind && line ~ /^[[:space:]]/; i++) line = substr(line, 2)
      code = code line "\n"
    }
    END { printf "%s", (done ? code : buf) }'
}

supports_thinking() {
  curl -fsS "$OLLAMA_URL/api/show" -d "$(jq -n --arg m "$1" '{model:$m}')" \
    | jq -e '((.capabilities // []) | index("thinking")) != null' >/dev/null
}

get_digest() {
  curl -fsS "$OLLAMA_URL/api/tags" \
    | jq -r --arg m "$1" '[.models[] | select(.name==$m or .model==$m or .name==($m+":latest"))][0].digest // "unknown"'
}

OLLAMA_VERSION="$(curl -fsS "$OLLAMA_URL/api/version" | jq -r '.version // "unknown"' || echo unknown)"

for model in "$@"; do
  mkdir -p "$OUT_DIR/$model"
  # brak zbiorczego meta.json = przerwany przebieg, gotowe odpowiedzi mozna zachowac
  resume=false; [ -f "$OUT_DIR/$model/meta.json" ] || resume=true
  rm -f "$OUT_DIR/$model/meta.json"
  STATUS_CSV="$OUT_DIR/$model/gen_status.csv"
  echo "model,prompt,mode,seed,status,reason,script_bytes,date" > "$STATUS_CSV"
  case "$THINK" in
    true|false) THINK_JSON="$THINK" ;;
    auto) if supports_thinking "$model"; then THINK_JSON=true; else THINK_JSON=none; fi ;;
  esac
  DIGEST="$(get_digest "$model" || echo unknown)"

  for p in "$PROMPTS_DIR"/prompt*.txt; do
    name="$(basename "${p%.txt}")"
    out="$OUT_DIR/$model/$name"
    if $resume && [ -f "$out.sh" ] && jq -e --argjson s "$SEED" --argjson nc "$NUM_CTX" \
         --arg mode "$MODE" --arg d "$DIGEST" \
         '.seed==$s and .num_ctx==$nc and .mode==$mode and .digest==$d and .status!="api_error"' \
         "$out.meta.json" >/dev/null 2>&1; then
      jq -r --arg b "$(wc -c < "$out.sh" | tr -d ' ')" \
        '[.model,.prompt,.mode,.seed,.status,(.done_reason|gsub("[,\"\r\n]";"")),$b,.date] | map(tostring) | join(",")' \
        "$out.meta.json" >> "$STATUS_CSV"
      echo "-- $model / $name: gotowe, pomijam"
      continue
    fi
    echo ">> [$MODE] $model / $name (think=$THINK_JSON, T=$TEMPERATURE, seed=$SEED, num_predict=$NUM_PREDICT, num_ctx=$NUM_CTX)"

    started="$(date -u +%Y-%m-%dT%H:%M:%SZ)"
    t0="$(date +%s.%N)"
    request_ok=true
    rc=0
    jq -n --arg m "$model" --rawfile c "$p" --arg suf "$SUFFIX" \
          --argjson schema "$SCHEMA" --argjson st "$ST" \
          --argjson t "$TEMPERATURE" --argjson s "$SEED" \
          --argjson np "$NUM_PREDICT" --argjson nc "$NUM_CTX" --arg th "$THINK_JSON" '{
        model:$m, stream:false,
        messages:[{role:"user",content:$c}],
        options:{temperature:$t, seed:$s, num_predict:$np, num_ctx:$nc}}
        | if $th != "none" then .think = ($th == "true") else . end
        | if $st then .format=$schema | .messages[0].content += $suf else . end' \
      | curl -fsS --max-time "$MAX_TIME" "$OLLAMA_URL/api/chat" -d @- > "$out.json" \
      || { rc=$?; request_ok=false; }
    t1="$(date +%s.%N)"
    wall="$(awk -v a="$t0" -v b="$t1" 'BEGIN{printf "%.3f", b-a}')"

    status=ok
    reason=unknown
    content=""
    if [ "$request_ok" = false ]; then
      # kod 28 curl = przekroczony MAX_TIME: model nie skonczyl odpowiedzi
      if [ "$rc" -eq 28 ]; then status=timeout; reason=max_time
      else status=api_error; reason=request_failed; fi
      : > "$out.json"
      : > "$out.sh"
    elif jq -e 'has("error")' "$out.json" >/dev/null 2>&1; then
      status=api_error
      reason="$(jq -r '.error | tostring' "$out.json" | head -c 200)"
      : > "$out.sh"
    else
      reason="$(jq -r '.done_reason // "unknown"' "$out.json" 2>/dev/null || echo unknown)"
      content="$(jq -r '.message.content // ""' "$out.json" 2>/dev/null || true)"
      if [ "$reason" = length ]; then
        status=truncated
        : > "$out.sh"
      elif [ -z "${content//[[:space:]]/}" ]; then
        status=empty
        : > "$out.sh"
      elif [ "$MODE" = structured ]; then
        if jq -er '.message.content | fromjson | .script | select(type=="string")' \
              "$out.json" > "$out.sh" 2>/dev/null; then
          [ -n "$(tr -d '[:space:]' < "$out.sh")" ] || status=empty
        else
          status=no_script
          : > "$out.sh"
        fi
      else
        first="$(awk 'NF{print; exit}' <<< "$content")"
        if grep -q '^[[:space:]]*```' <<< "$content" || [[ "$first" == '#!'* ]]; then
          extract_bash <<< "$content" > "$out.sh"
          [ -n "$(tr -d '[:space:]' < "$out.sh")" ] || status=empty
        else
          status=no_script
          : > "$out.sh"
        fi
      fi
    fi

    [ "$status" = ok ] || : > "$out.sh"
    reason_csv="$(printf '%s' "$reason" | tr -d ',"\r\n')"
    printf '%s,%s,%s,%s,%s,%s,%s,%s\n' "$model" "$name" "$MODE" "$SEED" \
      "$status" "$reason_csv" "$(wc -c < "$out.sh" | tr -d ' ')" "$started" >> "$STATUS_CSV"

    timing='{}'
    [ "$request_ok" = true ] && timing="$(jq -c '{total_duration_ns:(.total_duration // null), load_duration_ns:(.load_duration // null), prompt_eval_count:(.prompt_eval_count // null), prompt_eval_duration_ns:(.prompt_eval_duration // null), eval_count:(.eval_count // null), eval_duration_ns:(.eval_duration // null)}' "$out.json" 2>/dev/null || echo '{}')"
    jq -n --arg model "$model" --arg digest "$DIGEST" --arg ov "$OLLAMA_VERSION" \
          --arg date "$started" --arg prompt "$name" --arg mode "$MODE" --arg th "$THINK_JSON" \
          --arg status "$status" --arg reason "$reason" \
          --argjson t "$TEMPERATURE" --argjson s "$SEED" \
          --argjson np "$NUM_PREDICT" --argjson nc "$NUM_CTX" \
          --argjson wall "$wall" --argjson timing "$timing" \
          '{model:$model, digest:$digest, ollama_version:$ov, date:$date, prompt:$prompt, mode:$mode,
            think:$th, temperature:$t, seed:$s, num_predict:$np, num_ctx:$nc,
            status:$status, done_reason:$reason, wall_time_s:$wall} + $timing' \
      > "$out.meta.json"

    [ "$status" = ok ] || echo "!! $model / $name: status=$status (done_reason=$reason)" >&2
    chmod +x "$out.sh"
  done

  jq -s '{model:.[0].model, digest:.[0].digest, ollama_version:.[0].ollama_version,
          date:.[0].date, mode:.[0].mode, think:.[0].think, temperature:.[0].temperature,
          seed:.[0].seed, num_predict:.[0].num_predict, num_ctx:.[0].num_ctx, prompts:.}' \
    "$OUT_DIR/$model"/prompt*.meta.json > "$OUT_DIR/$model/meta.json"
done