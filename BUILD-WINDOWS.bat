@echo off
chcp 65001 >nul
cd /d "%~dp0"
echo =====================================
echo   Build Bible Bingo for Windows 10/11
echo =====================================
echo.
where node >nul 2>nul
if errorlevel 1 (
  echo Node.js is not installed. Install the LTS version from https://nodejs.org/ then run this file again.
  pause
  exit /b 1
)
echo Installing required packages...
call npm install
if errorlevel 1 goto failed
echo.
echo Creating Windows installer...
call npm run dist
if errorlevel 1 goto failed
echo.
echo SUCCESS! The installer is in the dist folder.
explorer "%~dp0dist"
pause
exit /b 0
:failed
echo.
echo Build failed. Check the error messages above and ensure internet access is available.
pause
exit /b 1
