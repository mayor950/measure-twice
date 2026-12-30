@echo off
chcp 65001 >nul
echo Testing the PowerShell watcher...
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0selftest.ps1" %*
pause
