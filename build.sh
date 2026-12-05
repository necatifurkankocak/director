#!/usr/bin/env bash
# Builds skills/<name>/ from ortak/ (shared rules) and kaynak/<name>/ (skill-specific parts),
# in English (*.md) and Turkish (*.tr.md).
# Edit ortak/ and kaynak/, never skills/. `./build.sh --check` fails if skills/ is out of date.
set -euo pipefail
cd "$(dirname "$0")"

build() { # output folder; English is SKILL.md, the Turkish copy is SKILL.tr.md
  for n in director director-projects; do
    mkdir -p "$1/$n/references"
    for l in "" .tr; do
      cat "kaynak/$n/bas$l.md" "kaynak/$n/kip$l.md" "ortak/cekirdek$l.md" "kaynak/$n/son$l.md" > "$1/$n/SKILL$l.md"
    done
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
