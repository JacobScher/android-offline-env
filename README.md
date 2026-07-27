# Android Offline Build Environment

Portable offline toolchain for building **android-compose-demo** (and similar AGP 9.3 / Compose projects) without network access.

Built from the requirements in the Grok share conversation:
https://grok.com/share/bGVnYWN5LWNvcHk_d2ab1451-84a6-4203-a347-ce2b86e3325b

Companion app repo: https://github.com/JacobScher/android-compose-demo

## Contents (split zips)

| Zip | Contents | Approx size |
|-----|----------|-------------|
| `01-gradle-9.5.0.zip` | Gradle 9.5.0 (bin distribution) | ~140 MB |
| `02-android-sdk-minimal.zip` | cmdline-tools, platform-tools, build-tools 36.0.0, platforms android-37.0 (+ `android-37` symlink), licenses | ~500 MB |
| `03-gradle-home-cache.zip` | Pre-warmed `GRADLE_USER_HOME` (deps for AGP 9.3, Kotlin 2.3.21, Compose BOM 2026.06, project deps) | ~900 MB–1 GB |

Also in this repo (not in the big zips):

- `setup.sh` — extract + verify layout
- `env.sh` — export `JAVA_HOME` / `ANDROID_HOME` / `GRADLE_USER_HOME` / `PATH`
- `BUILD_NOTES.md` — host requirements and known caveats

## Quick start

```bash
# 1. Clone this repo (or download the release assets)
git clone https://github.com/JacobScher/android-offline-env.git
cd android-offline-env

# 2. Download release assets into ./dist (or place the three zips there)
# gh release download v1.0.0 -D dist

# 3. Extract
./setup.sh

# 4. Load env (requires a JDK 17+ on the host)
source ./env.sh

# 5. Build a project
cd /path/to/android-compose-demo
echo "sdk.dir=$ANDROID_HOME" > local.properties
gradle assembleDebug   # or ./gradlew if wrapper present
```

## Required host pieces (not bundled)

- **JDK 17+** (Temurin / OpenJDK). Not shipped to keep size down and avoid license ambiguity.
- **x86_64 Linux** (or macOS/Windows with matching binaries). Official Android `aapt2` / build-tools are x86_64; ARM hosts need qemu or native arm aapt2 overrides.
- Enough free disk for extract (~2–3 GB).

## Layout after setup

```text
android-offline-env/
├── gradle-9.5.0/          # also linked as gradle-9.5/
├── android-sdk/
│   ├── cmdline-tools/latest/
│   ├── platform-tools/
│   ├── build-tools/36.0.0/
│   ├── platforms/android-37.0/   # symlink android-37 -> android-37.0
│   └── licenses/
├── gradle-home/           # set GRADLE_USER_HOME here
├── setup.sh
├── env.sh
└── README.md
```

## SDK packages included

- `cmdline-tools;latest`
- `platform-tools`
- `build-tools;36.0.0`
- `platforms;android-37.0` (API 37)
- accepted `licenses/`

## Cache warm status

Gradle dependency cache was populated by configuring and compiling **android-compose-demo** with:

- AGP 9.3.0
- Kotlin 2.3.21
- Compose BOM 2026.06.00
- compileSdk / targetSdk 37

Resource linking (`aapt2`) was validated for package inclusion; full APK link on the build host may require an x86_64 `aapt2` (included in AGP transforms inside `gradle-home`).

## License note

Android SDK components are subject to the Android SDK License Agreement.
Gradle is Apache-2.0. Do not redistribute in ways that violate those terms.
