# Ghost Net AI

A rebranded rebuild of the [JARVIS](https://github.com/AbuZar-Ansarii/Jarvis) on-device AI agent — renamed **Ghost Net AI**, with the assistant **Ghost** and a green hologram.

## Contents

- **App** (repo root): Flutter/Dart Android app source.
- **`apk/`**: prebuilt release APK (`GhostNetAI-app.apk`).
- **`web-hud/`**: standalone holographic HUD — open `motoko_hud.html` in a browser (EN/AR/JA neural voice via a local Edge-TTS server).

## Changes from the original JARVIS

- Rebranded to **Ghost Net AI** / **Ghost** (wake word "Hey Ghost", female Motoko-style neural voice).
- App icon = the green Ghost hologram character.
- Green interface (replaced the cyan theme).
- Android Auto / AAEnabler metadata (`com.google.android.gms.car.application`) + landscape support.
- Foldable-friendly (`resizeableActivity` + full `configChanges`).

## Build

Requires Flutter 3.50.x and the Android SDK.

```bash
flutter pub get
flutter build apk --release
```

## Note

Personal project. Original app by [AbuZar-Ansarii](https://github.com/AbuZar-Ansarii).
