@echo off
echo ==========================================
echo       Starting Amira AI E-Commerce
echo ==========================================

echo [1/2] Starting Backend Server (Node.js ^& Python Scheduler)...
start "Amira Backend Server" /D "backend" cmd /c "npm run dev"

echo Waiting for backend to initialize (10 seconds)...
timeout /t 10 >nul

echo [2/2] Launching Desktop Application...
start "" "frontend\release\Amira-win32-x64\Amira.exe"

echo ==========================================
echo       Amira is running!
echo ==========================================
echo Note: Do not close the Backend Server window.
pause
