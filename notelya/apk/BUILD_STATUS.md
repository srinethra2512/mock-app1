# Build status

Requested output: `notelya-1.0.0-release.apk`

Status: **Not built in this environment** because Flutter/Dart SDK is not installed (`flutter` not found in PATH on this machine).

## To build locally

From `notelya/`:

```bash
flutter pub get
flutter analyze
flutter test
flutter build apk --release
```

Then copy/rename the APK:

```powershell
Copy-Item build/app/outputs/flutter-apk/app-release.apk apk/notelya-1.0.0-release.apk -Force
```
