@echo off
setlocal
cd /d "%~dp0"

where gradle >nul 2>nul
if errorlevel 1 (
  echo ERROR: Gradle 8.7 is not installed or is not in PATH.
  echo Install Gradle 8.7, or use the GitHub Actions workflow.
  pause
  exit /b 1
)

if not exist "app\src\main\assets\lib" mkdir "app\src\main\assets\lib"
echo Downloading Leaflet and SheetJS...
curl --retry 3 -fL https://unpkg.com/leaflet@1.9.4/dist/leaflet.css -o app\src\main\assets\lib\leaflet.css
if errorlevel 1 goto download_error
curl --retry 3 -fL https://unpkg.com/leaflet@1.9.4/dist/leaflet.js -o app\src\main\assets\lib\leaflet.js
if errorlevel 1 goto download_error
curl --retry 3 -fL https://cdn.sheetjs.com/xlsx-0.20.3/package/dist/xlsx.full.min.js -o app\src\main\assets\lib\xlsx.full.min.js
if errorlevel 1 goto download_error

echo Building debug APK...
gradle --no-daemon assembleDebug
if errorlevel 1 goto build_error

echo.
echo APK ready:
echo %CD%\app\build\outputs\apk\debug\app-debug.apk
pause
exit /b 0

:download_error
echo ERROR: Could not download required libraries. Check your internet connection.
pause
exit /b 1

:build_error
echo ERROR: APK build failed. Review the Gradle output above.
pause
exit /b 1
