#!/usr/bin/env bash
# Director installer: copies one Director skill and the skills it relies on into Claude Code's
# skills folder, each pinned to a known commit. Existing skill folders are left alone
# unless you pass --force. Needs git; SkillSpector also needs Python 3.12+ and pip.
#
#   curl -fsSL https://raw.githubusercontent.com/necatifurkankocak/director/main/install.sh | bash
#   ... | bash -s -- projects     director-projects (experimental) instead of director
#   bash install.sh [classic|projects] [--force]   (--force overwrites skills you already have)
set -euo pipefail

DEST="${CLAUDE_SKILLS_DIR:-$HOME/.claude/skills}"
FORCE=0; SKILL=director
for a in "$@"; do
  case "$a" in
    --force) FORCE=1 ;;
    classic) SKILL=director ;;
    projects) SKILL=director-projects ;;
    *) echo "usage: install.sh [classic|projects] [--force]"; exit 1 ;;
  esac
done
command -v git >/dev/null || { echo "git is required"; exit 1; }
mkdir -p "$DEST"
TMP="$(mktemp -d)"; trap 'rm -rf "$TMP"' EXIT
INSTALLED=()

fetch() { # repo commit -> clone dir
  local dir="$TMP/${1//\//_}"
  git clone -q "https://github.com/$1" "$dir"
  git -C "$dir" checkout -q "$2"
  echo "$dir"
}

copy() { # source folder, skill name
  if [ -e "$DEST/$2" ] && [ "$FORCE" -eq 0 ]; then
    echo "  = $2 (already there, kept; use --force to replace)"; return
  fi
  rm -rf "${DEST:?}/$2"; cp -R "$1" "$DEST/$2"; INSTALLED+=("$2"); echo "  + $2"
}

echo "Installing into $DEST"

d=$(fetch necatifurkankocak/director main)
copy "$d/skills/$SKILL" "$SKILL"

d=$(fetch juliobsz/skills 65131d38dc5206b7cac77464fe98b40137d1a5fc)
copy "$d/awwwards" awwwards; copy "$d/jury" jury

d=$(fetch Jakeschincariol/founder-skill fd9385b0cfe1b96bebce3898fbd506d73eff5a9d)
for s in "$d"/skills/founder-*; do copy "$s" "$(basename "$s")"; done

d=$(fetch DietrichGebert/ponytail ebd8654c2c627f721eb8f9c0d1bd4090a29f9e10)
for s in "$d"/skills/ponytail*; do [ -d "$s" ] && copy "$s" "$(basename "$s")"; done

d=$(fetch nutlope/hallmark 04977e15f3dfd6ee4b74c887dac3eb52665d6c92)
copy "$d/skills/hallmark" hallmark

d=$(fetch vercel-labs/agent-skills 5a37a6329fbad3666c3207392a6a7c0110e92efb)
copy "$d/skills/web-design-guidelines" web-design-guidelines

SS=9af01233e8f77a83c230829787e243e56d5c24e7
d=$(fetch NVIDIA/skillspector "$SS")
copy "$d/skills/skill-inspector" skill-inspector

# SkillSpector command-line scanner, then a static scan of everything just installed.
if ! command -v skillspector >/dev/null; then
  if command -v pip3 >/dev/null; then
    pip3 install -q --user "git+https://github.com/NVIDIA/skillspector.git@$SS" \
      || echo "  ! SkillSpector could not be installed; scan the skills yourself before use"
    PATH="$(python3 -m site --user-base 2>/dev/null)/bin:$PATH" || true # pip --user puts the command here, often not on PATH
  else
    echo "  ! pip3 not found; install SkillSpector (Python 3.12+) and scan the skills before use"
  fi
fi
if ! command -v skillspector >/dev/null; then
  echo "  ! skillspector command not found: no scan ran; scan the skills yourself before use"
elif [ "${#INSTALLED[@]}" -gt 0 ]; then
  REPORTS="$DEST/.director-scans"; mkdir -p "$REPORTS"
  echo "Scanning with SkillSpector (static, no model calls); reports in $REPORTS"
  for s in "${INSTALLED[@]}"; do
    skillspector scan "$DEST/$s" --no-llm --format json --output "$REPORTS/$s.json" >/dev/null 2>&1 \
      && echo "  scanned $s" || echo "  ! $s: scan failed or found issues, read $REPORTS/$s.json"
  done
  echo "Read any report with findings before you use that skill. Matches on lines that forbid an action are often false alarms."
fi

echo "Done. Built-in to Claude, nothing to install: deep-research."
