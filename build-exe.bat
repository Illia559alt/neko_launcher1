@echo off
chcp 65001 >nul
cd /d "%~dp0"
echo Building Neko Launcher + Setup.exe (this takes a few minutes the first time)...
call npm run build:installer
if errorlevel 1 goto fail
echo.
echo Done! Your installer: "Neko Launcher Setup.exe" in this folder
start "" "%~dp0"
pause
exit /b 0
:fail
echo.
echo Something went wrong. Send the text above to Claude.
pause
exit /b 1
