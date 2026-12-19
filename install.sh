#!/usr/bin/env bash
# Set up an Ubuntu machine. Safe to run again after a git pull.
#   ./install.sh                  everything (desktop steps only if GNOME is present)
#   ./install.sh dotfiles tools   just those steps
# Steps: packages dotfiles tools desktop apps latex
set -euo pipefail
cd "$(dirname "$0")"
source scripts/lib.sh

[[ $EUID -ne 0 ]] || { echo "Run this as your normal user, not root." >&2; exit 1; }

steps=("$@")
if [[ ${#steps[@]} -eq 0 ]]; then
  steps=(packages dotfiles tools)
  command -v gnome-shell >/dev/null && steps+=(desktop apps)
fi
for s in "${steps[@]}"; do
  case "$s" in
    packages|dotfiles|tools|desktop|apps|latex) ;;
    *) echo "Unknown step: $s (use: packages dotfiles tools desktop apps latex)" >&2; exit 1 ;;
  esac
done
for s in "${steps[@]}"; do
  log "Step: $s"
  "scripts/$s.sh"
done
log "Done. Log out and back in to pick up the new shell, groups and shortcuts."
