# Build notes

## Source conversation

Grok share: https://grok.com/share/bGVnYWN5LWNvcHk_d2ab1451-84a6-4203-a347-ce2b86e3325b

Requested offline zip for building `JacobScher/android-compose-demo` in a no-network sandbox.

## Package IDs (sdkmanager)

```bash
sdkmanager --sdk_root="$ANDROID_HOME" \
  "platform-tools" \
  "build-tools;36.0.0" \
  "platforms;android-37.0"
```

Note: the package id is `platforms;android-37.0` (not `android-37`). A symlink `platforms/android-37 -> android-37.0` is included so `compileSdk = 37` resolves.

## Gradle

- Distribution: Gradle **9.5.0** bin (`gradle-9.5-bin` / `gradle-9.5.0-bin`)
- Wrapper URL used by the demo: `https://services.gradle.org/distributions/gradle-9.5-bin.zip` (maps to 9.5.x)

## AGP 9.x project tip

AGP 9+ has built-in Kotlin. Remove `org.jetbrains.kotlin.android` from app modules and use:

```kotlin
plugins {
    alias(libs.plugins.android.application)
    alias(libs.plugins.compose.compiler)
}
kotlin { jvmToolchain(17) }
```

## aarch64 hosts

Official `aapt2` from Maven is x86_64. On ARM:

- Prefer building on x86_64, or
- Provide `android.aapt2FromMavenOverride` pointing at a native aapt2 new enough for API 37 resources (Debian 2.19 is too old).

## Size target

| Piece | Uncompressed (approx) |
|-------|------------------------|
| Gradle 9.5.0 | 150 MB |
| Minimal SDK | 490 MB |
| Gradle home cache | 900 MB–1.2 GB |
| **Total** | **~1.5–2 GB** |
