#!/usr/bin/env bash
# CLI packages, login shell and Docker access.
set -euo pipefail
source "$(dirname "$0")/lib.sh"

log "Installing apt packages"
sudo apt-get update
mapfile -t pkgs < <(list apt.txt)
apt_install "${pkgs[@]}"

# Ubuntu renames these two binaries
mkdir -p "$HOME/.local/bin"
ln -sfn /usr/bin/batcat "$HOME/.local/bin/bat"
ln -sfn /usr/bin/fdfind "$HOME/.local/bin/fd"

user="$(id -un)"
sudo usermod -aG docker "$user"
if [[ "$(getent passwd "$user" | cut -d: -f7)" != /usr/bin/fish ]]; then
  log "Making fish the login shell"
  sudo chsh -s /usr/bin/fish "$user"
fi
