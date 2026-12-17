#!/bin/sh
OUT=/work/results/shellcheck_all.csv
echo "run,model,script,error,warning,info,style,total" > "$OUT"
for f in /work/results/runs/run_*/*/scripts/*.sh; do
  [ -s "$f" ] || continue
  run=$(echo "$f" | cut -d/ -f5); model=$(echo "$f" | cut -d/ -f6)
  shellcheck -s bash -f gcc "$f" 2>/dev/null | awk -v r="$run" -v m="$model" -v s="$(basename "$f")" '
    / error: /{e++} / warning: /{w++} / note: /{i++} / style: /{st++}
    END{printf "%s,%s,%s,%d,%d,%d,%d,%d\n", r,m,s,e,w,i,st,e+w+i+st}' >> "$OUT"
done
awk -F, 'NR>1{n[$2]++;e[$2]+=$4;w[$2]+=$5;i[$2]+=$6;s[$2]+=$7;t[$2]+=$8;if($8==0)c[$2]++}
  END{print "model,scripts,error,warning,info,style,total,clean_pct"
  for(m in n)printf "%s,%d,%d,%d,%d,%d,%d,%.1f\n",m,n[m],e[m],w[m],i[m],s[m],t[m],c[m]/n[m]*100}' \
  "$OUT" | tee /work/results/shellcheck_summary.csv