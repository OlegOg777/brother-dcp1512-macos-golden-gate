#!/usr/bin/env bash

set -euo pipefail

if ! command -v brew >/dev/null 2>&1; then
  printf '%s\n' "Homebrew is not installed."
  printf '%s\n' "Install it from https://brew.sh/ and run this script again."
  exit 1
fi

printf '%s\n' "This will add and trust the ws/brlaser Homebrew tap."
printf '%s' "Continue? [y/N] "
read -r answer

case "$answer" in
  y|Y|yes|YES)
    ;;
  *)
    printf '%s\n' "Installation cancelled."
    exit 0
    ;;
esac

brew tap ws/brlaser
brew trust ws/brlaser
brew install --cask brlaser

printf '\n%s\n' "brlaser installation completed."
printf '%s\n' "Open System Settings > Printers & Scanners."
printf '%s\n' "Remove the old printer queue and add it again using a brlaser driver."

