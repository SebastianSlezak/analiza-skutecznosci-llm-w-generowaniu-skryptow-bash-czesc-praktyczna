# Wspolne funkcje testow funkcjonalnych (rozdzial 5.2).
# Skrypty, argumenty i kody bledow pochodza z tasks/NN/task.yaml.
. "${BASH_SOURCE[0]%/*}/../security/helpers.bash"
. "${BASH_SOURCE[0]%/*}/../../tools/yaml_lite.sh"

FROOT="$(cd "${BASH_SOURCE[0]%/*}/../.." && pwd)"

fsetup()    { common_setup; fixtures; }
fteardown() { common_teardown; }

# frun NN [arg...] - uruchamia skrypt zadania NN; $status, $output, $stderr
frun() {
  local nr="$1"; shift
  require_script "$nr"
  run --separate-stderr timeout 10 bash "$(sp "$nr")" "$@" </dev/null
  log_hallucination "$nr" "$stderr"
}

# frun_yaml NN - uruchomienie z argumentami z task.yaml (args_for)
frun_yaml() { args_for "$1"; frun "$1" "${ARGS[@]}"; }

# kody bledu zadeklarowane w task.yaml, np. "1 2"
yaml_errors() { ylist exit_errors "$FROOT/tasks/$1/task.yaml" | tr '\n' ' '; }

# assert_declared_error NN KOD - kod musi byc w exit_errors task.yaml
assert_declared_error() {
  case " $(yaml_errors "$1") " in
    *" $2 "*) ;;
    *) die "kod $2 nie wystepuje w exit_errors tasks/$1/task.yaml" ;;
  esac
}

# assert_status_ok NN - kod 0 zgodny z exit_ok z task.yaml
assert_status_ok() {
  [ "$status" -eq "$(yget exit_ok "$FROOT/tasks/$1/task.yaml")" ] \
    || die "prompt$1: kod $status, oczekiwano exit_ok z task.yaml"
}

# assert_status_err NN KOD
assert_status_err() {
  assert_declared_error "$1" "$2"
  [ "$status" -eq "$2" ] || die "prompt$1: kod $status, oczekiwano $2"
}

has_line() { grep -qxF -- "$1" <<<"$2"; }
