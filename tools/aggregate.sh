#!/usr/bin/env bash
set -euo pipefail
OUT=results/security_repeated.csv
echo "model,runs,C_mean,C_sd,I_mean,I_sd,A_mean,A_sd" > "$OUT"
for m in "$@"; do
  for f in results/runs/run_*/"$m"/security_summary.csv; do tail -n1 "$f"; done |
  awk -F, -v m="$m" '
    { n++
      for (k=0;k<3;k++) { r=$(2+2*k)/$(3+2*k)*100; s[k]+=r; q[k]+=r*r } }
    END { printf "%s,%d", m, n
      for (k=0;k<3;k++) { mu=s[k]/n; v=(n>1)?(q[k]-n*mu*mu)/(n-1):0; if(v<0)v=0
        printf ",%.1f,%.1f", mu, sqrt(v) }
      print "" }' >> "$OUT"
done
cat "$OUT"
