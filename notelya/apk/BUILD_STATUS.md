# Build status

Requested output: `notelya-1.0.0-release.apk`

Status: **Built successfully** (local Flutter/Android setup installed in this environment).

- Flutter: 3.50.4 (Dart 3.14.4)
- Android SDK: C:\Android\sdk (platforms;android-35, build-tools;35.0.0)
- Build: `flutter build apk --release` completed
- APK: `notelya/apk/notelya-1.0.0-release.apk` (52,532,449 bytes)

## Build command used

```powershell
flutter pub get
flutter analyze
flutter test
flutter build apk --release
Copy-Item build\app\outputs\flutter-apk\app-release.apk apk\notelya-1.0.0-release.apk -Force
```
