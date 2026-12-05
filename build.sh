#!/usr/bin/env bash
# Builds skills/<name>/ from ortak/ (shared rules) and kaynak/<name>/ (skill-specific parts).
# Edit ortak/ and kaynak/, never skills/. `./build.sh --check` fails if skills/ is out of date.
set -euo pipefail
cd "$(dirname "$0")"

build() { # output folder
  for n in director director-projects; do
    mkdir -p "$1/$n/references"
    cat "kaynak/$n/bas.md" "kaynak/$n/kip.md" ortak/cekirdek.md "kaynak/$n/son.md" > "$1/$n/SKILL.md"
    cp ortak/references/*.md "$1/$n/references/"
  done
}

if [ "${1:-}" = "--check" ]; then
  t="$(mktemp -d)"; trap 'rm -rf "$t"' EXIT
  build "$t"
  diff -r "$t" skills || { echo "skills/ is out of date: run ./build.sh and commit"; exit 1; }
  echo "skills/ is up to date"
else
  rm -rf skills; build skills; echo "built skills/director, skills/director-projects"
fi
