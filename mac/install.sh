#!/bin/sh
# Mac: repo -> this machine. Existing files are saved as *.bak first.
#   mac/install.sh            copy zshrc + starship.toml into place
#   mac/install.sh --brew     also run brew bundle
#   mac/install.sh --capture  starship.toml only: this machine -> repo (zshrc is hand-maintained)
set -eu
here=$(cd "$(dirname "$0")" && pwd)

put() { # repo file, destination
  [ -f "$2" ] && cp "$2" "$2.bak"
  mkdir -p "$(dirname "$2")"
  cp "$1" "$2"
  echo "installed $2"
}

if [ "${1:-}" = "--capture" ]; then
  cp "$HOME/.config/starship.toml" "$here/starship.toml"
  echo "captured starship.toml; review with: git diff"
  exit 0
fi

put "$here/zshrc" "$HOME/.zshrc"
put "$here/starship.toml" "$HOME/.config/starship.toml"
[ -f "$HOME/.zshrc.local" ] || echo "note: no ~/.zshrc.local; copy mac/zshrc.local.example if you need bun/pyenv/pnpm"

[ "${1:-}" = "--brew" ] && brew bundle --file "$here/Brewfile"
echo "Rex: ~/.config/rex/init.lua is written by 'leaf rex install', not by this script."
