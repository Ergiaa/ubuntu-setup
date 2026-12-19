# ubuntu-setup

My dotfiles, configs and install scripts for Ubuntu 26.04 LTS.

## Install

```bash
sudo apt install -y git
git clone https://github.com/Ergiaa/ubuntu-setup.git ~/ubuntu-setup
cd ~/ubuntu-setup
./install.sh
```

Log out and back in afterwards. Keep the folder: the files in `$HOME` are symlinks into it.

Run only some steps with `./install.sh dotfiles tools`.

| Step | What it does |
| --- | --- |
| `packages` | CLI packages from apt, fish as login shell, Docker group |
| `dotfiles` | Symlinks `home/` into `$HOME`, moving existing files to `~/.dotfiles-backup/` |
| `tools` | mise tools (Neovim, Node, Bun, uv, gh, Claude Code), Rust, tmux and Neovim plugins |
| `desktop` | foot, Nerd Font, GNOME shortcuts and settings |
| `apps` | VS Code with extensions, Flathub apps |
| `latex` | TeX Live and pandoc; only runs when named |

With no arguments, `desktop` and `apps` run only if GNOME is installed, so this also works on a server.

## Update

```bash
git pull && ./install.sh dotfiles
```

Edits to linked files change this repo directly. To add a file, put it at the same path under `home/`.

## Add a language

```bash
mise use -g go        # latest version, on every machine
mise use -g java@21   # a specific version
mise use python@3.13  # this project only
```

`-g` writes to `home/.config/mise/config.toml` here, so commit it and other machines get it too.

## Do by hand

- Copy `~/.ssh` keys from the old machine or make new ones.
- Import the GPG key, then run `scripts/signing.sh` to turn on commit signing.
- `gh auth login`, `atuin login`, and sign in to Claude Code.
- NVIDIA laptop: `sudo ubuntu-drivers install`, then reboot.
- Firewall: `sudo ufw enable` (allow SSH first on a remote machine).
- Display scaling: Settings > Displays.

Never commit keys or tokens. Machine-only fish settings can go in `set -U` variables, which stay out of this repo.

## Shortcuts (GNOME)

| Keys | Action |
| --- | --- |
| Super+Return | Terminal |
| Super+Q | Close window |
| Super+F | Full screen |
| Super+1..9 | Go to workspace |
| Super+Shift+1..9 | Move window to workspace |
| Super+Shift+Return | Browser |
| Super+Shift+E | Files |
| Super+Shift+N | Neovim |
| Super+Shift+T | btop |
