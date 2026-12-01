@echo off
setlocal EnableExtensions
set "WT_SELF=%~f0"
title Windows Update uitschakelen - Marco Beenen
fltmc >nul 2>&1
if errorlevel 1 (
    powershell.exe -NoProfile -Command "try { Start-Process -FilePath $env:WT_SELF -Verb RunAs -ErrorAction Stop } catch { Write-Error $_; exit 1 }"
    if errorlevel 1 (
        echo Administratorrechten niet verkregen.
        pause
        exit /b 1
    )
    exit /b 0
)
if not exist "%~dp0Windows_Update_Beheer.ps1" (
    echo FOUT: Windows_Update_Beheer.ps1 ontbreekt. Pak de volledige ZIP uit.
    pause
    exit /b 1
)
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0Windows_Update_Beheer.ps1" -Mode Disable
set "WT_CODE=%errorlevel%"
echo.
pause
exit /b %WT_CODE%
