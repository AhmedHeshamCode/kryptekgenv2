@echo off
title AccountGen Pro - Server

echo ========================================
echo   Starting AccountGen Pro
echo ========================================
echo.

:: Check if setup was run
if not exist "backend\node_modules" (
    echo [ERROR] Please run SETUP.bat first!
    pause
    exit /b 1
)

if not exist "frontend\node_modules" (
    echo [ERROR] Please run SETUP.bat first!
    pause
    exit /b 1
)

if not exist ".env" (
    echo [ERROR] Please run SETUP.bat first!
    pause
    exit /b 1
)

:: Check MongoDB
echo Checking MongoDB...
mongosh --eval "db.version()" >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo Starting MongoDB...
    net start MongoDB >nul 2>nul
    timeout /t 2 >nul
)

:: Start backend in new window
echo Starting Backend Server...
start "AccountGen Backend" cmd /k "cd backend && npm run dev"

:: Wait a bit for backend to start
timeout /t 3 >nul

:: Start frontend in new window
echo Starting Frontend Server...
start "AccountGen Frontend" cmd /k "cd frontend && npm run dev"

:: Wait a bit
timeout /t 5 >nul

echo.
echo ========================================
echo   Servers Started!
echo ========================================
echo.
echo Backend:  http://localhost:5000
echo Frontend: http://localhost:3000
echo.
echo Opening browser...
timeout /t 3 >nul
start http://localhost:3000

echo.
echo Press any key to stop all servers...
pause >nul

:: Kill the servers
taskkill /FI "WindowTitle eq AccountGen Backend*" /T /F >nul 2>nul
taskkill /FI "WindowTitle eq AccountGen Frontend*" /T /F >nul 2>nul

echo.
echo Servers stopped.
pause
