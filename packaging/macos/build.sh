#!/bin/bash
set -euo pipefail

here="$(cd "$(dirname "$0")" && pwd)"
package="$(cd "$here/../.." && pwd)"
out="${1:?usage: build.sh OUTPUT_FOLDER}"
blood="${BLOOD:-blood}"

[ "$(uname -s)" = Darwin ] || { echo "BloodType.app is built on macOS only" >&2; exit 1; }

mkdir -p "$out"
out="$(cd "$out" && pwd)"
app="$out/BloodType.app"
contents="$app/Contents"
icons="$out/blood-type.iconset"
version="$(tr -d '[:space:]' < "$package/VERSION")"
mkdir -p "$contents/MacOS" "$contents/Resources/licenses" "$icons"

(cd "$package" && "$blood" build blood_type.main --release -o "$contents/MacOS/blood-type")

for size in 16 32 128 256 512; do
  sips -z "$size" "$size" "$here/blood-type.png" --out "$icons/icon_${size}x${size}.png" >/dev/null
  double=$((size * 2))
  sips -z "$double" "$double" "$here/blood-type.png" --out "$icons/icon_${size}x${size}@2x.png" >/dev/null
done
iconutil --convert icns --output "$contents/Resources/blood-type.icns" "$icons"

cp "$package/THIRD-PARTY.md" "$contents/Resources/THIRD-PARTY.md"
cp "$package/packaging/licenses/"*.txt "$contents/Resources/licenses/"
cp "$here/Info.plist" "$contents/Info.plist"
plutil -replace CFBundleShortVersionString -string "$version" "$contents/Info.plist"
plutil -replace CFBundleVersion -string "$version" "$contents/Info.plist"
plutil -lint "$contents/Info.plist"

codesign --force --sign - "$app"
codesign --verify --strict "$app"
echo "Built $app, version $version"
