@echo off
title Employee Performance Evaluation System (EPES)
cd /d "%~dp0"

echo ===================================================
echo Starting EPES (The Office)...
echo ===================================================

java -jar target\employee-performance-evaluation-system-1.0.0-executable.jar

if %ERRORLEVEL% NEQ 0 (
    echo.
    echo An error occurred. Trying to run via Maven Wrapper...
    call mvnw.cmd exec:java
    pause
)
