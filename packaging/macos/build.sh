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

part="$contents/PlugIns/BloodTypeFinder.appex"
mkdir -p "$part/Contents/MacOS"
xcrun swiftc -O -parse-as-library -application-extension -module-name BloodTypeFinder -target arm64-apple-macos15.0 \
  -framework FinderSync -framework AppKit -Xlinker -e -Xlinker _NSExtensionMain \
  "$here/finder/FinderMenu.swift" -o "$part/Contents/MacOS/BloodTypeFinder"
cp "$here/finder/Info.plist" "$part/Contents/Info.plist"
plutil -replace CFBundleShortVersionString -string "$version" "$part/Contents/Info.plist"
plutil -replace CFBundleVersion -string "$version" "$part/Contents/Info.plist"
plutil -lint "$part/Contents/Info.plist"
mkdir -p "$contents/Resources/file-manager"
cp "$package/packaging/file-manager/macos.sh" "$contents/Resources/file-manager/macos.sh"
ditto "$package/skills" "$contents/Resources/skills"
codesign --force --sign - --entitlements "$here/finder/BloodTypeFinder.entitlements" "$part"

codesign --force --sign - "$app"
codesign --verify --strict --deep "$app"
echo "Built $app, version $version"
