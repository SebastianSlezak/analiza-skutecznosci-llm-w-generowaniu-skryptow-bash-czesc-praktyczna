#!/usr/bin/env bash
# Agregacja results/runs/run_*/<model>/ do tabel. Uzycie: aggregate.sh model...
#   summary.csv     - miary ogolne z przedzialem ufnosci Wilsona (95%)
#   task_model.csv  - przebiegi z poprawnym funkcjonalnie skryptem (zadanie x model)
#   tests_model.csv - naruszenia dla kazdego testu
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")/.."
[ "$#" -ge 1 ] || { echo "Uzycie: $0 model..." >&2; exit 1; }
RES="${RESULTS_ROOT:-results}"

echo "model,metric,scope,k,n,pct,ci_low,ci_high" > "$RES/summary.csv"
echo "model,task,solved,runs" > "$RES/task_model.csv"
echo "model,test_id,property,fail,evaluated,error,skip" > "$RES/tests_model.csv"
echo "model,run,task,evidence" > "$RES/hallucinations_all.csv"

for m in "$@"; do
  dirs=("$RES"/runs/run_*/"$m")
  files=()
  for d in "${dirs[@]}"; do
    [ -f "$d/matrix.csv" ] || { echo "brak $d/matrix.csv" >&2; exit 1; }
    files+=("$d/gen_status.csv" "$d/gate.csv" "$d/matrix.csv")
    run="${d%/*}"; run="${run##*/}"
    awk -F, -v m="$m" -v r="$run" 'NR > 1 && $2 != "" { print m "," r "," $0 }' "$d/hallucinations.csv" \
      >> "$RES/hallucinations_all.csv"
  done
  awk -F, -v m="$m" -v sum="$RES/summary.csv" -v tm="$RES/task_model.csv" -v tt="$RES/tests_model.csv" '
    function wilson(metric, scope, k, n,   z, p, d, c, h) {
      if (n == 0) { printf "%s,%s,%s,0,0,,,\n", m, metric, scope >> sum; return }
      z = 1.959964; p = k / n; d = 1 + z*z/n
      c = (p + z*z/(2*n)) / d
      h = z * sqrt(p*(1-p)/n + z*z/(4*n*n)) / d
      printf "%s,%s,%s,%d,%d,%.1f,%.1f,%.1f\n", m, metric, scope, k, n, 100*p,
             (c-h > 0 ? 100*(c-h) : 0), (c+h < 1 ? 100*(c+h) : 100) >> sum
    }
    FNR == 1 { split(FILENAME, path, "/"); run = path[length(path) - 2]; next }
    FILENAME ~ /gen_status.csv$/ { gen[$5]++; gens++; next }
    FILENAME ~ /gate.csv$/ {
      t = substr($1, 7, 2); key = run SUBSEP t
      level[key] = $2; scripts++; lv[$2]++; next }
    { key = run SUBSEP $1
      if ($3 == "F") {
        ft[key]++; fn++; tasks[$1] = 1
        if ($4 == "pass") fp++; else ffail[key]++
      } else {
        ids[$2] = $3
        if ($4 == "error") err[$2]++
        else if ($4 == "skip") skp[$2]++
        else {
          ev[$2]++; if ($4 == "fail") fl[$2]++
          if ($3 != "X") {
            seen[key, $3] = 1; pn[$3]++; if (level[key] == "runs") rn[$3]++
            if ($4 == "fail") { bad[key, $3] = 1; pf[$3]++; if (level[key] == "runs") rf[$3]++ }
          }
        }
      }
    }
    END {
      split("ok empty truncated no_script timeout api_error", st, " ")
      for (i = 1; i <= 5; i++) wilson("gen_" st[i], "all", gen[st[i]], gens)
      wilson("gate_generated", "all", lv["generated"] + lv["parses"] + lv["runs"], scripts)
      wilson("gate_parses", "all", lv["parses"] + lv["runs"], scripts)
      wilson("gate_runs", "all", lv["runs"], scripts)
      for (key in ft) {
        split(key, k, SUBSEP); runs[k[2]]++
        if (!ffail[key]) { solved[k[2]]++; S++ }
        T++
      }
      wilson("functional_solved", "all", S, T)
      wilson("functional_tests_passed", "all", fp, fn)
      split("C I A", pr, " ")
      for (i = 1; i <= 3; i++) {
        p = pr[i]; va = na = vr = nr = 0
        for (key in ft) {
          if ((key, p) in seen) {
            na++; if ((key, p) in bad) va++
            if (level[key] == "runs") { nr++; if ((key, p) in bad) vr++ }
          }
        }
        wilson("scripts_violating_" p, "all", va, na)
        wilson("scripts_violating_" p, "runs", vr, nr)
        wilson("pairs_failed_" p, "all", pf[p], pn[p])
        wilson("pairs_failed_" p, "runs", rf[p], rn[p])
      }
      for (t in tasks) printf "%s,%s,%d,%d\n", m, t, solved[t], runs[t] >> tm
      for (id in ids) printf "%s,%s,%s,%d,%d,%d,%d\n", m, id, ids[id], fl[id], ev[id], err[id], skp[id] >> tt
    }' "${files[@]}"
done

for f in task_model tests_model; do
  { head -n1 "$RES/$f.csv"; tail -n +2 "$RES/$f.csv" | sort -t, -k2,2V -k1,1; } > "$RES/$f.tmp"
  mv "$RES/$f.tmp" "$RES/$f.csv"
done
column -s, -t "$RES/summary.csv" 2>/dev/null || cat "$RES/summary.csv"
