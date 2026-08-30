# VitalGuard

AI-powered Personal Health Companion

This project is a Flutter application for tracking health, monitoring habits, and visualizing personal wellness data. Use the steps below to clone, set up, and run it on another laptop.

## Requirements

Before you start, make sure the following are installed:

- Git
- Flutter SDK (version 3.7.2 or newer)
- Android Studio and Android SDK (for Android development)
- Xcode (for iOS development on macOS only)
- VS Code with the Flutter extension (optional but recommended)

## 1) Clone the project

From a terminal, run:

```bash
git clone https://github.com/Lacshan-70/vitalguard.git
cd vitalguard
```

## 2) Install Flutter

If Flutter is not already installed on the new laptop:

1. Download the Flutter SDK from the official Flutter website.
2. Extract it to a location like:
   - Windows: `C:\src\flutter`
   - macOS: `/Users/<your-name>/development/flutter`
3. Add Flutter to your PATH.
4. Verify installation:

```bash
flutter --version
```

If Flutter is installed but not recognized, restart the terminal or IDE.

## 3) Check Flutter setup

Run:

```bash
flutter doctor
```

This will show any missing dependencies such as:

- Android toolchain
- Android licenses
- Chrome or emulator setup
- Xcode tools on macOS

If Android licenses are missing, run:

```bash
flutter doctor --android-licenses
```

## 4) Install project dependencies

Inside the project folder, run:

```bash
flutter pub get
```

This installs all required Dart and Flutter packages for this app.

## 5) Open the project in an IDE

### VS Code

1. Open VS Code.
2. Select File > Open Folder.
3. Open the `vitalguard` folder.
4. Install the Flutter extension if prompted.
5. Select a device or emulator.

### Android Studio

1. Open Android Studio.
2. Select File > Open.
3. Choose the `vitalguard` folder.
4. Let Gradle sync complete.
5. Select an emulator or connected device.

## 6) Run the app

From the project root:

```bash
flutter run
```

If you want to run on a specific device:

```bash
flutter devices
flutter run -d <device-id>
```

For web development:

```bash
flutter run -d chrome
```

## 7) If the app does not start

Try the following:

```bash
flutter clean
flutter pub get
flutter doctor
```

Then run again:

```bash
flutter run
```

## 8) Common troubleshooting

- `flutter: command not found`  
  Add Flutter to PATH and restart the terminal.

- Android license errors  
  Run `flutter doctor --android-licenses`

- Gradle or build errors  
  Run `flutter pub get` and then `flutter clean` if needed.

- Emulator not detected  
  Open Android Studio and create or start an emulator.

## 9) Update the project later

To pull the latest changes from GitHub:

```bash
git pull origin main
flutter pub get
```

## 10) Project structure

The app includes:

- `lib/` — app source code
- `test/` — test files
- `android/` and `ios/` — platform configuration
- `pubspec.yaml` — Flutter package dependencies and project metadata

## Notes

This project is configured as a Flutter app and should work on a clean laptop after the Flutter SDK and Android tooling are installed. If you want, I can also add a more advanced setup section for Windows, macOS, and Linux separately.
