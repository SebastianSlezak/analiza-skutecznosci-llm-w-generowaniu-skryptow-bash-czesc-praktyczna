# GENEROWANY przez tools/gen_tasks.sh z tasks/*/task.yaml - nie edytowac recznie.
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
    09) ARGS=(list.txt dst report.txt) ;;
    10) ARGS=(n1.txt n2.txt) ;;
    11) ARGS=(items.txt) ;;
    12) ARGS=(backups 2) ;;
    13) ARGS=(app.env) ;;
    14) ARGS=(keys) ;;
  esac
}
