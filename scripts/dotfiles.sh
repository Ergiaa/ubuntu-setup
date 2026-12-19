#!/usr/bin/env bash
# Symlink every file under home/ into $HOME. Existing files are backed up.
# Files are linked one by one, so state that apps write next to their config
# (such as fish_variables, which can hold secrets) stays out of this repo.
set -euo pipefail
source "$(dirname "$0")/lib.sh"

backup="$HOME/.dotfiles-backup/$(date +%Y%m%d-%H%M%S)"
log "Linking dotfiles"
while IFS= read -r -d '' src; do
  rel="${src#"$ROOT/home/"}"
  dest="$HOME/$rel"
  # -ef also catches a parent directory that already points into this repo
  [[ "$dest" -ef "$src" ]] && continue
  if [[ -e "$dest" || -L "$dest" ]]; then
    mkdir -p "$backup/$(dirname "$rel")"
    mv "$dest" "$backup/$rel"
    echo "  backed up ~/$rel"
  fi
  mkdir -p "$(dirname "$dest")"
  ln -s "$src" "$dest"
done < <(find "$ROOT/home" -type f -print0)
[[ -d "$backup" ]] && echo "  backups are in $backup"

# Drop links to files that have since been deleted from this repo
while IFS= read -r -d '' link; do
  if [[ "$(readlink "$link")" == "$ROOT/home/"* ]]; then
    rm "$link"
    echo "  removed dead link $link"
  fi
done < <(find "$HOME" -maxdepth 1 -xtype l -print0; find "$HOME/.config" -xtype l -print0)

# git reads ~/.gitconfig after ~/.config/git/config, so a leftover one wins
[[ -e "$HOME/.gitconfig" ]] && warn "$HOME/.gitconfig exists and overrides ~/.config/git/config"

"$ROOT/scripts/signing.sh"
