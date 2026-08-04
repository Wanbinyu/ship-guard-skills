#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SRC="$ROOT/skills"
copy_skills() {
  mkdir -p "$1"
  for d in "$SRC"/*; do
    [ -d "$d" ] || continue
    n=$(basename "$d"); rm -rf "$1/$n"; cp -R "$d" "$1/$n"; echo "  + $n"
  done
}
CLAUDE=0; PROJECT=0; ALL=0
for a in "$@"; do case "$a" in --claude|-c) CLAUDE=1;; --project|-p) PROJECT=1;; --all|-a) ALL=1;; esac; done
[ $CLAUDE -eq 0 ] && [ $PROJECT -eq 0 ] && [ $ALL -eq 0 ] && CLAUDE=1
[ $CLAUDE -eq 1 ] || [ $ALL -eq 1 ] && copy_skills "$HOME/.claude/skills"
[ $ALL -eq 1 ] && copy_skills "$HOME/.agents/skills" && copy_skills "$HOME/.cursor/skills"
[ $PROJECT -eq 1 ] && for r in .claude/skills .agents/skills .cursor/skills; do copy_skills "$PWD/$r"; done
echo "Done."
