#!/bin/bash
set -euo pipefail

id="io.github.SteveBenner.BloodType.Finder"
app=""
for one in "/Applications/BloodType.app" "$HOME/Applications/BloodType.app"; do
  if [ -z "$app" ] && [ -d "$one" ]; then app="$one"; fi
done
part="$app/Contents/PlugIns/BloodTypeFinder.appex"

[ "$(uname -s)" = Darwin ] || { echo "This script is for macOS." >&2; exit 1; }

case "${1:-}" in
  install)
    [ -n "$app" ] || { echo "BloodType.app is in neither /Applications nor ~/Applications. Move it there first." >&2; exit 1; }
    [ -d "$part" ] || { echo "This BloodType.app is older than the Finder menu. Update it to 0.2.25 or newer." >&2; exit 1; }
    pluginkit -a "$part"
    pluginkit -e use -i "$id"
    echo "Switched on \"Send via BloodType\" in the right-click menu of Finder."
    echo "If it does not show, look in System Settings, General, Login Items & Extensions, Finder."
    ;;
  remove)
    pluginkit -e ignore -i "$id"
    echo "Switched off \"Send via BloodType\" in Finder. It leaves the Mac together with BloodType.app."
    ;;
  status)
    case "$(pluginkit -m -i "$id" 2>/dev/null)" in
      +*) echo installed ;;
      *) echo "not installed" ;;
    esac
    ;;
  *)
    echo "usage: macos.sh install|remove|status" >&2
    exit 2
    ;;
esac
