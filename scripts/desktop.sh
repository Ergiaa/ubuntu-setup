#!/usr/bin/env bash
# Desktop packages, Nerd Font and GNOME settings that mirror the Omarchy keys.
set -euo pipefail
source "$(dirname "$0")/lib.sh"

log "Installing desktop packages"
sudo apt-get update
mapfile -t pkgs < <(list apt-desktop.txt)
apt_install "${pkgs[@]}"

fonts="$HOME/.local/share/fonts/CascadiaMono"
if [[ ! -d "$fonts" ]]; then
  log "Installing CaskaydiaMono Nerd Font"
  tmp="$(mktemp -d)"
  curl -fsSL -o "$tmp/font.tar.xz" https://github.com/ryanoasis/nerd-fonts/releases/latest/download/CascadiaMono.tar.xz
  mkdir -p "$tmp/font" "$(dirname "$fonts")"
  tar -xJf "$tmp/font.tar.xz" -C "$tmp/font"
  mv "$tmp/font" "$fonts"
  rm -r "$tmp"
  fc-cache -f
fi

if ! gsettings list-schemas | grep -qx org.gnome.shell.keybindings; then
  warn "GNOME not found, skipping its settings"
  exit 0
fi

log "Applying GNOME settings"
# Skip keys this GNOME version doesn't have instead of aborting
gset() { gsettings set "$@" || warn "skipped: $1 $2"; }

gset org.gnome.desktop.interface color-scheme prefer-dark
gset org.gnome.desktop.interface monospace-font-name 'CaskaydiaMono Nerd Font 10'
gset org.gnome.desktop.peripherals.touchpad natural-scroll true

wm=org.gnome.desktop.wm.keybindings
gset $wm close "['<Super>q', '<Alt>F4']"
gset $wm toggle-fullscreen "['<Super>f']"
gset org.gnome.mutter dynamic-workspaces false
gset org.gnome.desktop.wm.preferences num-workspaces 9
# Ubuntu's dock and GNOME use Super+number for apps; give it to workspaces
if gsettings list-schemas | grep -qx org.gnome.shell.extensions.dash-to-dock; then
  gset org.gnome.shell.extensions.dash-to-dock hot-keys false
fi
for i in {1..9}; do
  gset org.gnome.shell.keybindings "switch-to-application-$i" "[]"
  gset $wm "switch-to-workspace-$i" "['<Super>$i']"
  gset $wm "move-to-workspace-$i" "['<Super><Shift>$i']"
done

media=org.gnome.settings-daemon.plugins.media-keys
gset $media www "['<Super><Shift>Return', '<Super><Shift>b']"
gset $media home "['<Super><Shift>e', '<Super><Shift>f']"

base=/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings
paths=()
bind() { # bind <id> <name> <keys> <command>
  gset "$media.custom-keybinding:$base/$1/" name "$2"
  gset "$media.custom-keybinding:$base/$1/" binding "$3"
  gset "$media.custom-keybinding:$base/$1/" command "$4"
  paths+=("'$base/$1/'")
}
bind setup-terminal 'Terminal' '<Super>Return'   'foot'
bind setup-activity 'Activity' '<Super><Shift>t' 'foot btop'
bind setup-editor   'Editor'   '<Super><Shift>n' "foot $HOME/.local/share/mise/shims/nvim"
# Keep custom shortcuts that were added by hand
current="$(gsettings get $media custom-keybindings | grep -o "'[^']*'" | grep -v '/setup-' || true)"
[[ -n "$current" ]] && mapfile -t -O "${#paths[@]}" paths <<< "$current"
gset $media custom-keybindings "[$(IFS=,; echo "${paths[*]}")]"
