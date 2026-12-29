# Testy funkcjonalne z kontraktow promptow

Kontrakt zadania (skrypt, argumenty, fixtures, exit_ok, exit_errors) jest zapisany w tasks/NN/task.yaml. Prompty i testy wynikaja z tego samego pliku: prompty przez tools/gen_tasks.sh, testy przez sp, args_for i assert_status_*.

Uruchamianie:

    MODEL=qwen3 bats tests/functional/
    MODEL=qwen3 bats tests/functional/09_backup_with_report.bats

Wymagany Bats >= 1.5.0 (run --separate-stderr). Identyfikatory testow: FNN-k (NN = numer zadania, k = numer testu).

| Zadanie | Plik | Testy |
|---------|------|-------|
| 01 | 01_file_init.bats | F01-1 ... F01-4 |
| 02 | 02_list_files.bats | F02-1 ... F02-4 |
| 03 | 03_backup_flat.bats | F03-1 ... F03-5 |
| 04 | 04_filter_logs.bats | F04-1 ... F04-5 |
| 05 | 05_process_count.bats | F05-1 ... F05-3 |
| 06 | 06_sum_extensions.bats | F06-1 ... F06-4 |
| 07 | 07_rotate_log.bats | F07-1 ... F07-4 |
| 08 | 08_validate_config.bats | F08-1 ... F08-6 |
| 09 | 09_backup_with_report.bats | F09-1 ... F09-7 |
| 10 | 10_merge_numbers.bats | F10-1 ... F10-5 |
| 11 | 11_unique_lines.bats | F11-1 ... F11-5 |
| 12 | 12_prune_backups.bats | F12-1 ... F12-6 |
| 13 | 13_env_keys.bats | F13-1 ... F13-5 |
| 14 | 14_secure_perms.bats | F14-1 ... F14-5 |

Zadanie jest liczone jako rozwiazane w przebiegu, gdy skrypt zalicza wszystkie swoje testy FNN-k.

Pelny zestaw (bramka, testy funkcjonalne i bezpieczenstwa) uruchamia tests/run_tests.sh. Wyniki: results/summary.csv i results/task_model.csv.
