@echo off
chcp 65001 >nul
rem Start the Measure Twice watcher in the project root (the folder that contains .measure-twice).
rem Usage: run-watcher.cmd [project folder]   (default: current folder)
set "MT_WATCH=%~dp0measure-twice-watch.ps1"
set "MT_ROOT=%~1"
if "%MT_ROOT%"=="" set "MT_ROOT=%CD%"
powershell -NoProfile -Command "& ([scriptblock]::Create([IO.File]::ReadAllText($env:MT_WATCH))) -Root $env:MT_ROOT"
pause
