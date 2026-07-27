#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")" && pwd)"
DIST="${DIST_DIR:-$ROOT/dist}"
cd "$ROOT"

need() { command -v "$1" >/dev/null || { echo "missing: $1"; exit 1; }; }
need unzip

extract_one() {
  local zip="$1" dest="$2"
  if [ ! -f "$zip" ]; then
    echo "WARN: missing $zip (download release assets into dist/)"
    return 1
  fi
  echo "Extracting $(basename "$zip") -> $dest"
  mkdir -p "$dest"
  unzip -q -o "$zip" -d "$dest"
}

mkdir -p "$DIST"
ok=0
extract_one "$DIST/01-gradle-9.5.0.zip" "$ROOT" && ok=$((ok+1)) || true
extract_one "$DIST/02-android-sdk-minimal.zip" "$ROOT" && ok=$((ok+1)) || true
extract_one "$DIST/03-gradle-home-cache.zip" "$ROOT" && ok=$((ok+1)) || true

# Convenience symlink
if [ -d "$ROOT/gradle-9.5.0" ] && [ ! -e "$ROOT/gradle-9.5" ]; then
  ln -sfn gradle-9.5.0 "$ROOT/gradle-9.5"
fi
if [ -d "$ROOT/android-sdk/platforms/android-37.0" ] && [ ! -e "$ROOT/android-sdk/platforms/android-37" ]; then
  ln -sfn android-37.0 "$ROOT/android-sdk/platforms/android-37"
fi

echo
echo "Extracted $ok/3 component zips into $ROOT"
echo "Next: source ./env.sh  (and install JDK 17+ if needed)"
./verify.sh 2>/dev/null || true
