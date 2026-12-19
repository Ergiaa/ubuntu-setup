# Editor
set -gx EDITOR nvim
set -gx SUDO_EDITOR nvim

# Bat settings
set -gx BAT_THEME ansi

# PATH
fish_add_path $HOME/.local/bin $HOME/.cache/.bun/bin $HOME/.cargo/bin $HOME/go/bin
# Lets scripts, editors and git find mise tools too
fish_add_path --append $HOME/.local/share/mise/shims
