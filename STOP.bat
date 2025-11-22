@echo off
echo Stopping all AccountGen Pro servers...

taskkill /FI "WindowTitle eq AccountGen Backend*" /T /F >nul 2>nul
taskkill /FI "WindowTitle eq AccountGen Frontend*" /T /F >nul 2>nul

:: Also kill any node processes running on our ports
for /f "tokens=5" %%a in ('netstat -aon ^| find ":5000" ^| find "LISTENING"') do taskkill /F /PID %%a >nul 2>nul
for /f "tokens=5" %%a in ('netstat -aon ^| find ":3000" ^| find "LISTENING"') do taskkill /F /PID %%a >nul 2>nul

echo.
echo All servers stopped.
pause
