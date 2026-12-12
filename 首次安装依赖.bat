@echo off
cd /d "%~dp0"
call npm ci
if errorlevel 1 (
 echo Dependency installation failed. Please check Node.js and network.
 pause
 exit /b 1
)
echo Installation completed. Double click the launcher to open Squishy Lab.
pause
