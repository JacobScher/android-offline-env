# shellcheck shell=bash
# Usage: source ./env.sh
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]:-$0}")" && pwd)"
export ANDROID_HOME="$ROOT/android-sdk"
export ANDROID_SDK_ROOT="$ANDROID_HOME"
export GRADLE_USER_HOME="$ROOT/gradle-home"
export PATH="$ROOT/gradle-9.5.0/bin:$ANDROID_HOME/platform-tools:$ANDROID_HOME/cmdline-tools/latest/bin:$PATH"

if [ -z "${JAVA_HOME:-}" ]; then
  for c in \
    "$ROOT/jdk" \
    /home/claw/Repos/SonimPTT/.tools/jdk-17 \
    /usr/lib/jvm/java-17-openjdk-arm64 \
    /usr/lib/jvm/java-17-openjdk-amd64 \
    /usr/lib/jvm/temurin-17-jdk-*; do
    if [ -x "$c/bin/java" ]; then export JAVA_HOME="$c"; break; fi
  done
fi

echo "ANDROID_HOME=$ANDROID_HOME"
echo "GRADLE_USER_HOME=$GRADLE_USER_HOME"
echo "JAVA_HOME=${JAVA_HOME:-<not set - install JDK 17+>}"
command -v gradle >/dev/null && gradle -v | head -3 || true
