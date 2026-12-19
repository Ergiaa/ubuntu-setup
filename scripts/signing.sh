#!/usr/bin/env bash
# Turn on commit signing for git, if this machine has a GPG secret key.
# Usage: signing.sh [KEY_ID]   (default: first secret key)
set -euo pipefail
source "$(dirname "$0")/lib.sh"

key="${1:-}"
if [[ -z "$key" ]] && command -v gpg >/dev/null; then
  key="$(gpg --list-secret-keys --with-colons 2>/dev/null | awk -F: '$1=="sec" && !k {k=$5} END {print k}' || true)"
fi
if [[ -z "$key" ]]; then
  log "No GPG key found, so commits will be unsigned. Import one, then run scripts/signing.sh"
  exit 0
fi
mkdir -p "$HOME/.config/git"
git config --file "$HOME/.config/git/local" user.signingkey "$key"
git config --file "$HOME/.config/git/local" commit.gpgSign true
log "Commit signing enabled with key $key"
