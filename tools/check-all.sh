#!/usr/bin/env bash
# Every check in this project, with a short answer: one line per check, and the full
# output only for a check that failed (saves tokens). From claude-setup's template.
# Research Red version: the syntax and mistake checks look only at our own scripts (tools/,
# every *.sh, top-level files), not the ~27,000 decomp files (that took 1.5 min). Never builds the ROM.
#   tools/check-all.sh          syntax checks + this project's own checks (tools/checks.txt)
#   tools/check-all.sh --quick  syntax only (seconds; under a minute in big projects)
# Syntax: every saved bash script parses (bash -n) and every saved Python file compiles.
# Real mistakes (full run, when installed): ruff and shellcheck, mistake rules only (docs/CODING.md).
# Own checks: tools/checks.txt, one command per line, e.g.  tests/run.sh  (# lines are skipped).
# Keep fixed: docs/keep-fixed.txt, "what | command" per line: fixes that must stay fixed (runs in --quick too).
# Every check has a time limit (2 min; CHECK_LIMIT=SECONDS changes it): one that runs out says
# TIMED OUT and the step it was in (a test may write its current step to the file in $CHECK_STEP).
# Exit 1 if anything failed. Runs at low priority; writes nothing in the project.
for _a in "$@"; do case "$_a" in -h|--help) awk 'NR>1 && /^#/ {sub(/^# ?/, ""); print; next} NR>1 {exit}' "$0"; exit 0 ;; esac; done   # help only prints (tool rules)
set -u
[ -z "${CHECK_NICE:-}" ] && CHECK_NICE=1 exec nice -n 10 bash "$0" "$@"
# CHECK_ROOT=DIR checks another project with this copy (for testing the template)
cd "${CHECK_ROOT:-$(git -C "$(dirname "$0")" rev-parse --show-toplevel 2>/dev/null || dirname "$0")}" || exit 1
LOG="$(mktemp -d)"; trap 'rm -rf "$LOG"' EXIT
bad=0

ours() {   # the files the syntax/mistake checks look at: tools/, every *.sh, top-level files
  { git ls-files -- tools '*.sh'; git ls-files | grep -v /; } | sort -u
}

check() {   # check NAME COMMAND...: runs it with a time limit, prints ok/FAIL and the time taken
  local name=$1; shift
  local t0=$SECONDS rc
  : > "$LOG/step"; export -f $(compgen -A function)
  CHECK_STEP="$LOG/step" timeout -k 10 "${CHECK_LIMIT:-120}" bash -c '"$@"' _ "$@" >"$LOG/out" 2>&1 </dev/null; rc=$?
  if [ $rc = 0 ]; then
    printf 'ok    %-34s %4ss\n' "$name" $((SECONDS - t0))
  else
    printf 'FAIL  %-34s %4ss\n' "$name" $((SECONDS - t0)); bad=1
    if [ $rc = 124 ] || [ $rc = 137 ]; then
      local at; at=$(cat "$LOG/step"); [ -n "$at" ] || at=$(grep . "$LOG/out" | tail -1)
      echo "        TIMED OUT after ${CHECK_LIMIT:-120}s, stuck in: ${at:-(nothing printed)}"
    fi
    tail -15 "$LOG/out" | sed 's/^/        /'
  fi
}

shells() {
  local f first n=0
  while IFS= read -r f; do
    [ -f "$f" ] || continue
    first=$(head -c 200 "$f" | head -1)   # the first line decides, not the name: a .sh can be Python
    case "$first" in
      '#!'*bash*|'#!'*/sh|'#!'*' sh') ;;
      '#!'*) continue ;;
      *) case "$f" in *.sh) ;; *) continue ;; esac ;;
    esac
    bash -n "$f" || { echo "FAIL $f"; return 1; }; n=$((n + 1))
  done < <(ours)
  echo "$n bash scripts parse"
}

pythons() {
  git ls-files '*.py' >"$LOG/py"
  [ -s "$LOG/py" ] || { echo "no Python files"; return 0; }
  python3 - "$LOG/py" <<'EOF'
import sys
bad = 0
for f in open(sys.argv[1]).read().splitlines():
    try:
        compile(open(f, encoding="utf-8", errors="replace").read(), f, "exec")
    except SyntaxError as e:
        print("FAIL", f, e); bad = 1
sys.exit(bad)
EOF
}

lint_py() {   # ruff's real-mistake rules only (syntax, undefined names): docs/CODING.md
  git ls-files '*.py' | xargs -r ruff check -q --no-cache --select E9,F63,F7,F82
}
lint_sh() {   # every saved bash script, through shellcheck at error level only
  shells >/dev/null || return 1
  ours | while IFS= read -r f; do [ -f "$f" ] && head -c 200 "$f" | head -1 | grep -qE '^#!.*(bash|/sh)' && printf '%s\0' "$f"; done | xargs -0 -r shellcheck -S error
}

check "bash scripts parse" shells
check "python files compile" pythons
if [ "${1:-}" != "--quick" ]; then
  command -v ruff >/dev/null && [ -n "$(git ls-files '*.py' | head -1)" ] && check "python: no real mistakes (ruff)" lint_py
  command -v shellcheck >/dev/null && check "bash: no real mistakes (shellcheck)" lint_sh
fi
if [ "${1:-}" != "--quick" ] && [ -f tools/checks.txt ]; then
  while IFS= read -r cmd; do
    case "$cmd" in ''|'#'*) continue ;; esac
    check "$cmd" bash -c "$cmd" </dev/null
  done < tools/checks.txt
fi
if [ -f docs/keep-fixed.txt ]; then   # fixes that must stay fixed: "what | command" per line, in --quick too
  while IFS='|' read -r what cmd; do
    case "$what" in ''|'#'*) continue ;; esac
    cmd="${cmd#"${cmd%%[![:space:]]*}"}"; what="${what%"${what##*[![:space:]]}"}"
    { [ -z "$cmd" ] || [ "$cmd" = "-" ]; } && continue   # "-" = a look by eye, at the monthly tune-up
    check "keep fixed: $what" bash -c "$cmd" </dev/null
  done < docs/keep-fixed.txt
fi
[ $bad = 0 ] && echo "All checks passed." || echo "Something failed: see above."
exit $bad
