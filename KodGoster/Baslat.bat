@echo off
chcp 65001 >nul
title Kod Gosterimi
cd /d "%~dp0"
if exist node.exe goto run
echo Ilk acilis: gerekli dosya indiriliyor (yaklasik 30 MB, internet gerekir)...
curl -fL -o node.tgz https://registry.npmjs.org/node-win-x64/-/node-win-x64-22.23.5.tgz || goto fail
tar -xf node.tgz package/bin/node.exe || goto fail
move /y package\bin\node.exe node.exe >nul
rmdir /s /q package
del node.tgz
certutil -hashfile node.exe SHA256 | findstr /i 247e9693d316da9857e44990e5e11709f596f18112251b8026ec6eed80bdf38a >nul || (del node.exe & goto fail)
:run
node.exe server.js
pause
exit /b
:fail
echo Indirme basarisiz. Interneti kontrol edip tekrar deneyin.
pause
