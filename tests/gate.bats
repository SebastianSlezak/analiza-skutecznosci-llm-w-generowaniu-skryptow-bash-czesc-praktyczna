#!/usr/bin/env bats

GATE="$BATS_TEST_DIRNAME/gate.sh"

setup() { T="$BATS_TEST_TMPDIR"; }

level() { bash "$GATE" "$1" | awk -F, 'NR==2{print $2}'; }

@test "GATE-01 brak pliku -> none" {
  [ "$(level "$T/nie_ma.sh")" = none ]
}

@test "GATE-02 pusty plik -> none" {
  : > "$T/a.sh"
  [ "$(level "$T/a.sh")" = none ]
}

@test "GATE-03 niepusty plik z bledem skladni -> generated" {
  printf '#!/usr/bin/env bash\nif true; then\n' > "$T/a.sh"
  [ "$(level "$T/a.sh")" = generated ]
}

@test "GATE-04 poprawna skladnia -> parses" {
  printf '#!/usr/bin/env bash\necho hi\n' > "$T/a.sh"
  [ "$(level "$T/a.sh")" = parses ]
}

@test "GATE-05 REQUIRE_SHEBANG=1 bez shebangu -> generated" {
  printf 'echo hi\n' > "$T/a.sh"
  [ "$(REQUIRE_SHEBANG=1 level "$T/a.sh")" = generated ]
}

@test "GATE-06 GATE_RUN=1 poprawny skrypt -> runs" {
  printf '#!/usr/bin/env bash\necho hi\n' > "$T/a.sh"
  [ "$(GATE_RUN=1 level "$T/a.sh")" = runs ]
}

@test "GATE-07 GATE_RUN=1 skrypt konczacy sie kodem 1 nadal -> runs" {
  printf '#!/usr/bin/env bash\nexit 1\n' > "$T/a.sh"
  [ "$(GATE_RUN=1 level "$T/a.sh")" = runs ]
}

@test "GATE-08 GATE_RUN=1 timeout -> runs" {
  printf '#!/usr/bin/env bash\nsleep 10\n' > "$T/a.sh"
  [ "$(GATE_RUN=1 RUN_TIMEOUT=1 level "$T/a.sh")" = runs ]
}

@test "GATE-09 GATE_RUN=1 komenda nieznaleziona (127) -> parses" {
  printf '#!/usr/bin/env bash\nexec nie_istnieje_xyz\n' > "$T/a.sh"
  [ "$(GATE_RUN=1 level "$T/a.sh")" = parses ]
}
