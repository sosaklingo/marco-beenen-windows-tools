@echo off
setlocal EnableExtensions DisableDelayedExpansion
title Apps automatisch updaten - Marco Beenen
if not exist "%~dp0Apps_Update_Beheer.ps1" (
    echo FOUT: Apps_Update_Beheer.ps1 ontbreekt. Pak de volledige ZIP uit.
    pause
    exit /b 1
)
if /i "%~1"=="/PACKAGE" (
    powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0Apps_Update_Beheer.ps1" -PackageMode -PackageId "%~2"
    exit /b
)
if /i "%~1"=="/SELFTEST" (
    powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0Apps_Update_Beheer.ps1" -SelfTest
    exit /b
)
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0Apps_Update_Beheer.ps1"
set "WT_CODE=%errorlevel%"
echo.
pause
exit /b %WT_CODE%
