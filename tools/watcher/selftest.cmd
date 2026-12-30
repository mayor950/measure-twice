@echo off
chcp 65001 >nul
rem Runs the script text directly, so Windows script-signing prompts and execution policy never block it.
set "MT_HERE=%~dp0"
set "MT_PY="
if /i "%~1"=="-Python" set "MT_PY=1"
echo Testing the watcher...
powershell -NoProfile -Command "& ([scriptblock]::Create([IO.File]::ReadAllText($env:MT_HERE + 'selftest.ps1')))"
pause
