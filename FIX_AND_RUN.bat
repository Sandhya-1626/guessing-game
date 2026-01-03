@echo off
echo ===================================================
echo     Attempting to fix PATH and run Task Manager
echo ===================================================
echo.

:: Manually add the standard Node.js path to this session
set "PATH=%PATH%;C:\Program Files\nodejs"

:: Verify if it worked
call npm --version >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERROR] npm is STILL not found.
    echo.
    echo This means Node.js might not be installed in the default location
    echo or the installation didn't complete.
    echo.
    echo Please try RESTARTING YOUR COMPUTER.
    echo.
    echo After restarting, come back and run this file again.
    pause
    exit
)

echo [SUCCESS] Found npm!
echo.
echo 1. Installing Backend...
cd backend
call npm install
if %errorlevel% neq 0 (
    echo Failed to install backend dependencies.
    pause
    exit
)
cd ..

echo.
echo 2. Installing Frontend...
cd frontend
call npm install
if %errorlevel% neq 0 (
    echo Failed to install frontend dependencies.
    pause
    exit
)
cd ..

echo.
echo 3. Starting Applications!
echo.
echo Backend will be at: http://localhost:3001
echo Frontend will be at: http://localhost:5173
echo.

start "Task Manager Backend" /min cmd /c "cd backend && npm run dev"
start "Task Manager Frontend" cmd /c "cd frontend && npm run dev"

echo App is starting... Check your browser!
pause
