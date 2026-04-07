@echo off
setlocal
title RDX & Wallpaper Collector by notbot06
cls

echo ===========================================
echo        Windows RDX Collector
echo        Developed by: notbot06
echo      https://github.com/notbot06
echo ===========================================
echo.
echo 1. Collect Both RDX Assets and Wallpaper
echo 2. Collect RDX Assets Only
echo 3. Collect Only Wallpaper
echo.
echo ===========================================
set /p choice="Enter selection (1-3): "

set SCRIPT_DIR=%~dp0

if "%choice%"=="1" goto BOTH
if "%choice%"=="2" goto RDX
if "%choice%"=="3" goto WALL

:BOTH
powershell -NoProfile -ExecutionPolicy Bypass -File "%SCRIPT_DIR%RDX-Collector.ps1"
powershell -NoProfile -ExecutionPolicy Bypass -File "%SCRIPT_DIR%Wallpaper-Collector.ps1"
goto END

:RDX
powershell -NoProfile -ExecutionPolicy Bypass -File "%SCRIPT_DIR%RDX-Collector.ps1"
goto END

:WALL
powershell -NoProfile -ExecutionPolicy Bypass -File "%SCRIPT_DIR%Wallpaper-Collector.ps1"
goto END

:END
echo.
echo Operation Finished.
pause
exit