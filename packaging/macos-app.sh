#!/bin/sh
# Package Chibi-Robo! Zip Lash Recompiled as a macOS DMG containing a complete .app bundle.
# Usage: macos-app.sh <binary> <version> <output.dmg>
set -eu
binary=$1
version=$2
output=$(pwd)/$3
here=$(cd "$(dirname "$0")" && pwd)
app_name="Chibi-Robo! Zip Lash Recompiled.app"
work=$(mktemp -d)
trap 'hdiutil detach "$work/mount" >/dev/null 2>&1 || true; rm -rf "$work"' EXIT
mkdir -p "$work/mount"
moltenvk_url=https://github.com/KhronosGroup/MoltenVK/releases/download/v1.4.2/MoltenVK-macos.tar
moltenvk_sha256=f95765a6229cb7b915990a2890ce12ebe36a730b021545d3d52ae69ce4c4024e
curl --fail --silent --show-error --location --retry 5 --retry-all-errors --retry-delay 5 --retry-max-time 180 --connect-timeout 20 --max-time 240 -o "$work/moltenvk.tar" "$moltenvk_url"
echo "$moltenvk_sha256  $work/moltenvk.tar" | shasum -a 256 -c -
tar xf "$work/moltenvk.tar" -C "$work" MoltenVK/LICENSE MoltenVK/MoltenVK/dynamic/dylib/macOS/libMoltenVK.dylib
contents="$work/$app_name/Contents"
mkdir -p "$contents/MacOS" "$contents/Resources" "$contents/Frameworks"
cp "$binary" "$contents/MacOS/chibi-robo-zip-lash"
chmod +x "$contents/MacOS/chibi-robo-zip-lash"
cp "$work/MoltenVK/MoltenVK/dynamic/dylib/macOS/libMoltenVK.dylib" "$contents/Frameworks/"
cp "$work/MoltenVK/LICENSE" "$contents/Resources/MoltenVK-LICENSE"
cp "$here/../recomplauncher.json" "$contents/Resources/recomplauncher.json"
cp "$here/Info.plist" "$contents/Info.plist"
/usr/libexec/PlistBuddy -c "Set :CFBundleShortVersionString $version" -c "Set :CFBundleVersion $version" "$contents/Info.plist"
icons=$work/zakuro.iconset
mkdir "$icons"
for size in 16 32 128 256; do
  sips -z "$size" "$size" "$here/zakuro.png" --out "$icons/icon_${size}x${size}.png" >/dev/null
  double=$((size * 2))
  sips -z "$double" "$double" "$here/zakuro.png" --out "$icons/icon_${size}x${size}@2x.png" >/dev/null
done
cp "$here/zakuro.png" "$icons/icon_512x512.png"
iconutil -c icns "$icons" -o "$contents/Resources/zakuro.icns"
codesign --force --deep --sign - "$work/$app_name"
package="$work/package"
mkdir "$package"
cp -R "$work/$app_name" "$package/"
cp "$here/../recomplauncher.json" "$package/recomplauncher.json"
hdiutil create -volname "Chibi-Robo! Zip Lash Recompiled" -srcfolder "$package" -ov -format UDZO "$output" >/dev/null
hdiutil attach "$output" -nobrowse -readonly -mountpoint "$work/mount" >/dev/null
test -f "$work/mount/$app_name/Contents/MacOS/chibi-robo-zip-lash"
test -f "$work/mount/recomplauncher.json"
hdiutil detach "$work/mount" >/dev/null
