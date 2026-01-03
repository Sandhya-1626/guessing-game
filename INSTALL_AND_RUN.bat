@echo off
echo ========================================================
echo        Task Manager App - One-Click Setup
echo ========================================================
echo.

:: Check if Node is installed
where node >nul 2>nul
if %errorlevel% neq 0 (
    echo [ERROR] Node.js is NOT installed!
    echo.
    echo I will now open the Node.js download page for you.
    echo 1. Download the "LTS" version.
    echo 2. Run the installer.
    echo 3. Click "Next" through all the steps.
    echo 4. IMPORTANT: Close this window and run this file again after installing!
    echo.
    echo Press any key to open the download page...
    pause >nul
    start https://nodejs.org/
    exit
)

echo [OK] Node.js is installed!
echo.
echo Installing dependencies...
echo.

cd backend
call npm install
if %errorlevel% neq 0 (
    echo [ERROR] Failed to install backend dependencies.
    pause
    exit
)
cd ..

cd frontend
call npm install
if %errorlevel% neq 0 (
    echo [ERROR] Failed to install frontend dependencies.
    pause
    exit
)
cd ..

echo.
echo ========================================================
echo    Setup Complete! Starting App...
echo ========================================================
echo.
echo Backend running on port 3001...
echo Frontend running on port 5173...
echo.

start "Task Manager Backend" /min cmd /c "cd backend && npm run dev"
start "Task Manager Frontend" cmd /c "cd frontend && npm run dev"

echo The app is opening in your browser!
echo (If it doesn't open automatically, go to http://localhost:5173)
echo.
pause
