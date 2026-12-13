#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")"

if ! command -v flutter >/dev/null 2>&1; then
  echo "ERROR: Flutter SDK is not installed or not on PATH."
  echo "Install Flutter and Android Studio, then run this script again."
  exit 1
fi

echo "[1/4] Creating Android platform files if needed..."
if [ ! -d android ]; then
  flutter create --platforms=android --org com.kunmuslim .
fi

echo "[2/4] Fetching Dart/Flutter packages..."
flutter pub get

echo "[3/4] Checking the project..."
flutter analyze

echo "[4/4] Building release APK..."
flutter build apk --release

APK="build/app/outputs/flutter-apk/app-release.apk"
if [ -f "$APK" ]; then
  echo
  echo "APK created: $APK"
else
  echo "Build command finished, but expected APK was not found."
  exit 1
fi
