@echo off
mkdir app\src\main\assets\lib 2>nul
curl -fsSL https://unpkg.com/leaflet@1.9.4/dist/leaflet.css -o app\src\main\assets\lib\leaflet.css
curl -fsSL https://unpkg.com/leaflet@1.9.4/dist/leaflet.js -o app\src\main\assets\lib\leaflet.js
curl -fsSL https://cdn.sheetjs.com/xlsx-0.20.3/package/dist/xlsx.full.min.js -o app\src\main\assets\lib\xlsx.full.min.js
echo Offline libraries downloaded into app\src\main\assets\lib\
pause
