# AquaFlow - Water Management Android App (Flutter/Dart)

AquaFlow is a Flutter application focused on water management. It includes a mobile-friendly dashboard and additional sections for usage, alerts, and settings.

## Features
- Dashboard with core metrics:
  - Tank level
  - Daily consumption
  - Leak alerts
  - Water quality
- Bottom navigation with 4 tabs:
  - Dashboard
  - Usage
  - Alerts
  - Settings
- Quick action button to sync irrigation schedules.

## Flutter environment setup
If Flutter is not installed, use the helper script:

```bash
./scripts/install_flutter.sh
```

Or install to a custom path:

```bash
./scripts/install_flutter.sh /path/to/flutter
```

Then export Flutter in your shell:

```bash
export PATH="$HOME/.local/flutter/bin:$PATH"
flutter doctor
```

## Run the app (Android)
1. Ensure Flutter + Android SDK are installed.
2. Connect an Android emulator/device.
3. Run:
   ```bash
   flutter pub get
   flutter run
   ```
