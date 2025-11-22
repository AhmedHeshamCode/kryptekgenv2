@echo off
echo ========================================
echo   AccountGen Pro - Easy Setup
echo ========================================
echo.

:: Check if Node.js is installed
where node >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo [ERROR] Node.js is not installed!
    echo Please download and install Node.js from: https://nodejs.org/
    echo.
    pause
    exit /b 1
)

echo [OK] Node.js is installed
node --version
npm --version
echo.

:: Check if MongoDB is running
echo Checking MongoDB...
mongosh --eval "db.version()" >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo [WARNING] MongoDB is not running!
    echo Starting MongoDB service...
    net start MongoDB >nul 2>nul
    if %ERRORLEVEL% NEQ 0 (
        echo [ERROR] Could not start MongoDB.
        echo Please install MongoDB from: https://www.mongodb.com/try/download/community
        echo Or start it manually with: net start MongoDB
        echo.
        pause
        exit /b 1
    )
)

echo [OK] MongoDB is running
echo.

:: Create .env file if it doesn't exist
if not exist ".env" (
    echo Creating .env file...
    copy .env.example .env >nul
    echo [OK] .env file created
    echo.
    echo IMPORTANT: Edit .env file and set JWT_SECRET to a random string!
    echo Press any key to open .env file in notepad...
    pause >nul
    notepad .env
)

:: Install backend dependencies
echo Installing backend dependencies...
cd backend
if not exist "node_modules" (
    call npm install
    if %ERRORLEVEL% NEQ 0 (
        echo [ERROR] Failed to install backend dependencies
        pause
        exit /b 1
    )
    echo [OK] Backend dependencies installed
) else (
    echo [OK] Backend dependencies already installed
)
cd ..
echo.

:: Install frontend dependencies
echo Installing frontend dependencies...
cd frontend
if not exist "node_modules" (
    call npm install
    if %ERRORLEVEL% NEQ 0 (
        echo [ERROR] Failed to install frontend dependencies
        pause
        exit /b 1
    )
    echo [OK] Frontend dependencies installed
) else (
    echo [OK] Frontend dependencies already installed
)
cd ..
echo.

echo ========================================
echo   Setup Complete!
echo ========================================
echo.
echo Next steps:
echo 1. Run START.bat to start the application
echo 2. Open http://localhost:3000 in your browser
echo 3. Register an account
echo.
pause
