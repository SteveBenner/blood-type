#!/usr/bin/env bash
set -euo pipefail

name="send_via_bloodtype.py"
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
data="${XDG_DATA_HOME:-}"
[ -n "$data" ] || data="$HOME/.local/share"
place="$data/nautilus-python/extensions/$name"

again() { echo "Files shows the change after it starts again. Close your Files windows, then run: nautilus -q"; }

case "${1:-}" in
  install)
    [ -x "$HOME/.local/bin/blood-type" ] || command -v blood-type >/dev/null || { echo "BloodType is not installed. Install it first." >&2; exit 1; }
    command -v nautilus >/dev/null || { echo "This menu is for Files (Nautilus), which is not installed." >&2; exit 1; }
    if ! dpkg-query -W -f='${Status}' python3-nautilus 2>/dev/null | grep -q 'ok installed'; then
      echo "Files needs one package for this menu. Run: sudo apt install python3-nautilus" >&2
      exit 3
    fi
    install -Dm644 "$here/$name" "$place"
    echo "Installed \"Send via BloodType\" in the right-click menu of Files."
    again
    ;;
  remove)
    rm -f "$place"
    echo "Removed \"Send via BloodType\" from Files."
    again
    ;;
  status)
    if [ -f "$place" ]; then echo installed; else echo "not installed"; fi
    ;;
  *)
    echo "usage: ubuntu.sh install|remove|status" >&2
    exit 2
    ;;
esac
