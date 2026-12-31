#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -ne 1 ] || [ ! -x "$1" ]; then
  echo "usage: packaging/linux/install.sh PATH-TO-BLOOD-TYPE" >&2
  exit 2
fi

here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
data="${XDG_DATA_HOME:-}"
[ -n "$data" ] || data="$HOME/.local/share"

install -Dm755 "$1" "$HOME/.local/bin/blood-type"
install -Dm644 "$here/io.github.SteveBenner.BloodType.desktop" "$data/applications/io.github.SteveBenner.BloodType.desktop"
install -Dm644 "$here/io.github.SteveBenner.BloodType.svg" "$data/icons/hicolor/scalable/apps/io.github.SteveBenner.BloodType.svg"
install -Dm644 "$here/../../THIRD-PARTY.md" "$data/doc/blood-type/THIRD-PARTY.md"
for text in "$here"/../licenses/*.txt; do
  install -Dm644 "$text" "$data/doc/blood-type/licenses/$(basename "$text")"
done

icons="$data/icons/hicolor"
if [ -f "$icons/icon-theme.cache" ] && command -v gtk-update-icon-cache >/dev/null; then
  gtk-update-icon-cache --quiet --force --ignore-theme-index "$icons" || echo "The icon cache in $icons was not refreshed, so the BloodType icon may be missing until the next login." >&2
fi

echo "Installed blood-type in $HOME/.local/bin"
