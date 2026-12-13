@echo off
setlocal
cd /d "%~dp0"

where flutter >nul 2>nul
if errorlevel 1 (
  echo ERROR: Flutter SDK is not installed or not on PATH.
  echo Install Flutter and Android Studio, then run this script again.
  exit /b 1
)

if not exist android (
  echo [1/4] Creating Android platform files...
  flutter create --platforms=android --org com.kunmuslim .
  if errorlevel 1 exit /b 1
)

echo [2/4] Fetching packages...
flutter pub get
if errorlevel 1 exit /b 1

echo [3/4] Checking project...
flutter analyze
if errorlevel 1 exit /b 1

echo [4/4] Building release APK...
flutter build apk --release
if errorlevel 1 exit /b 1

echo.
echo APK: build\app\outputs\flutter-apk\app-release.apk
endlocal
