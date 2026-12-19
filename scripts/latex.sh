#!/usr/bin/env bash
# LaTeX and pandoc. Large, so it only runs when asked for.
set -euo pipefail
source "$(dirname "$0")/lib.sh"
sudo apt-get update
mapfile -t pkgs < <(list apt-latex.txt)
apt_install "${pkgs[@]}"
