@echo off
echo ========================================
echo CORS Attack POC - Starting Server
echo ========================================
echo.

REM Check if node_modules exists
if not exist "node_modules" (
    echo Installing dependencies...
    npm install
    echo.
)

echo Starting attacker server...
echo.
node server.js

pause
