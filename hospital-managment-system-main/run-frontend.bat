@echo off
setlocal
title CareSync HMS - React Frontend (Port 5173)
cd /d "%~dp0frontend"

echo ========================================================
echo  CareSync Hospital Management System - Frontend
echo ========================================================

where node >nul 2>nul
if errorlevel 1 (
  echo ERROR: Node.js is not installed or not available in PATH.
  echo Install the LTS version from https://nodejs.org/ and reopen this window.
  pause
  exit /b 1
)

where npm >nul 2>nul
if errorlevel 1 (
  echo ERROR: npm is not available in PATH. Reinstall Node.js LTS.
  pause
  exit /b 1
)

if not exist "node_modules\vite\bin\vite.js" (
  echo Installing frontend dependencies. This may take a few minutes...
  call npm install
  if errorlevel 1 (
    echo.
    echo ERROR: Dependency installation failed. Check your internet connection
    echo and try running "npm install" manually inside the frontend folder.
    pause
    exit /b 1
  )
)

echo.
echo Starting frontend at http://localhost:5173
call npm run dev
pause
