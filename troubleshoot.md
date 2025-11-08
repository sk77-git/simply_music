# Troubleshoot.md

## SimplyMusic Flutter App – Quick Fixes

### 1️⃣ on_audio_query Namespace Error

**Problem:** Namespace not specified
**Solution:** Add `namespace = 'com.lucasjosino.on_audio_query'` inside `android {}` in `build.gradle` of the plugin, then `flutter clean && flutter pub get && flutter run`

### 2️⃣ Build Tools 33.0.1 Not Found

**Problem:** Failed to find Build Tools revision 33.0.1
**Solution:** Install Build-Tools 33.0.1 via SDK Manager or `sdkmanager "build-tools;33.0.1"`, then rebuild.

### 3️⃣ Kotlin/Java Target Mismatch

**Problem:** Java target 1.8 and Kotlin target 17 mismatch
**Solution:** Set in `build.gradle` inside `android {}`:

```gradle
compileOptions { sourceCompatibility JavaVersion.VERSION_17; targetCompatibility JavaVersion.VERSION_17 }
kotlinOptions { jvmTarget = '17' }
```

Then `flutter clean && flutter pub get && flutter run`
