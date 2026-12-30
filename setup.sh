#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

profile="${1:-}"
if [[ "$profile" != "mdm" && "$profile" != "default" ]]; then
  echo "Usage: ./setup.sh <mdm|default> [--install]" >&2
  exit 1
fi

if [[ "${2:-}" == "--install" ]]; then
  brew install stow
  brew install --cask nikitabobko/tap/aerospace
  brew tap FelixKratz/formulae
  brew install borders
  if [[ "$profile" == "mdm" ]]; then
    brew install --cask karabiner-elements
  fi
fi

stow --target="$HOME" common "$profile"
