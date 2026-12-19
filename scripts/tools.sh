#!/usr/bin/env bash
# Languages and CLI tools via mise, plus Rust, tmux and Neovim plugins.
set -euo pipefail
source "$(dirname "$0")/lib.sh"

if ! command -v mise >/dev/null; then
  log "Installing mise"
  curl -fsSL https://mise.run | sh
fi
log "Installing tools from ~/.config/mise/config.toml"
cd "$HOME"
mise install --yes

if ! rustup toolchain list 2>/dev/null | grep -q stable; then
  log "Installing Rust"
  rustup default stable
fi

tpm="$HOME/.config/tmux/plugins/tpm"
if [[ ! -d "$tpm" ]]; then
  log "Installing tmux plugins"
  git clone --depth 1 https://github.com/tmux-plugins/tpm "$tpm"
  "$tpm/bin/install_plugins" || warn "tmux plugins: press prefix + I inside tmux"
fi

log "Installing Neovim plugins"
nvim --headless "+Lazy! restore" +qa || warn "Neovim plugins will finish installing when you open nvim"
