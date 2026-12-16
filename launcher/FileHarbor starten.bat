@echo off
setlocal
cd /d "%~dp0.."
powershell.exe -WindowStyle Minimized -NoProfile -ExecutionPolicy Bypass -STA -File "%~dp0..\src\FileHarbor.ps1"
if errorlevel 1 (
    echo.
    echo FileHarbor konnte nicht gestartet werden.
    pause
)
endlocal
