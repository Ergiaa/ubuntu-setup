#!/usr/bin/env bash
# VS Code (Microsoft apt repo) and GUI apps from Flathub.
set -euo pipefail
source "$(dirname "$0")/lib.sh"

if ! command -v code >/dev/null; then
  log "Installing VS Code"
  apt_install curl gnupg
  curl -fsSL https://packages.microsoft.com/keys/microsoft.asc | sudo gpg --dearmor --yes -o /usr/share/keyrings/microsoft.gpg
  sudo tee /etc/apt/sources.list.d/vscode.sources >/dev/null <<'EOF'
Types: deb
URIs: https://packages.microsoft.com/repos/code
Suites: stable
Components: main
Architectures: amd64 arm64
Signed-By: /usr/share/keyrings/microsoft.gpg
EOF
  sudo apt-get update
  apt_install code
fi
for ext in $(list vscode.txt); do
  code --install-extension "$ext" --force >/dev/null || warn "VS Code extension failed: $ext"
done

log "Installing Flathub apps"
apt_install flatpak
sudo flatpak remote-add --if-not-exists flathub https://flathub.org/repo/flathub.flatpakrepo
for app in $(list flatpak.txt); do
  sudo flatpak install -y --noninteractive flathub "$app" || warn "flatpak failed: $app"
done
