#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")" && pwd)"
fail=0
check() {
  if [ -e "$1" ]; then echo "OK  $1"; else echo "MISSING $1"; fail=1; fi
}
check "$ROOT/gradle-9.5.0/bin/gradle"
check "$ROOT/android-sdk/platforms/android-37.0/android.jar"
check "$ROOT/android-sdk/build-tools/36.0.0"
check "$ROOT/android-sdk/platform-tools/adb"
check "$ROOT/android-sdk/licenses/android-sdk-license"
check "$ROOT/gradle-home/caches"
exit $fail
