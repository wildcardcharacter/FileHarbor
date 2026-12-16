@echo off
setlocal
powershell.exe -WindowStyle Hidden -NoProfile -ExecutionPolicy Bypass -STA -File "%~dp0Verknüpfung erstellen.ps1"
exit /b %errorlevel%
