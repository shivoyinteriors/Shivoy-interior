@echo off
REM Shivoy Interiors - Simple Startup Script

setlocal enabledelayedexpansion

REM Change to current directory
cd /d "%~dp0"

echo.
echo ╔════════════════════════════════════════════════════════════╗
echo ║   SHIVOY INTERIORS - LOCAL SERVER STARTUP                  ║
echo ╚════════════════════════════════════════════════════════════╝
echo.

REM Check if Node.js is installed
where node >nul 2>nul
if errorlevel 1 (
    echo ❌ Node.js is not installed!
    echo Please install from: https://nodejs.org/
    pause
    exit /b 1
)

REM Show versions
echo ✓ Checking environment...
node --version
npm --version
echo.

REM Clean install (optional - uncomment if needed)
REM echo Cleaning old dependencies...
REM rmdir /s /q node_modules 2>nul
REM del package-lock.json 2>nul

echo ⏳ Installing dependencies... (this may take 1-2 minutes)
echo.
call npm install
if errorlevel 1 (
    echo ❌ Failed to install dependencies
    pause
    exit /b 1
)

echo.
echo ✓ Dependencies installed successfully!
echo.
echo ╔════════════════════════════════════════════════════════════╗
echo ║   🌐 STARTING DEVELOPMENT SERVER                           ║
echo ║   📍 Access at: http://localhost:8080                      ║
echo ║   🔥 Press Ctrl+C to stop                                  ║
echo ╚════════════════════════════════════════════════════════════╝
echo.

REM Start the dev server
call npm run dev

pause
