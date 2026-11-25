@echo off
setlocal
title CareSync HMS - Java Backend (Port 8080)
cd /d "%~dp0backend"

where java >nul 2>nul
if errorlevel 1 (
  echo ERROR: Java is not installed or not available in PATH.
  echo Install JDK 21 and reopen this window.
  pause
  exit /b 1
)

where mvn >nul 2>nul
if errorlevel 1 (
  echo ERROR: Maven is not available in PATH.
  echo Install Maven 3.9+ or run "mvn spring-boot:run" from your IDE terminal.
  pause
  exit /b 1
)

call mvn spring-boot:run
pause
