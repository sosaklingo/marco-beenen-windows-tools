@echo off
setlocal EnableExtensions
title Windows Update-groepsbeleid - Marco Beenen
set "WT_SYSTEM=%SystemRoot%\System32"
if exist "%SystemRoot%\Sysnative\mmc.exe" set "WT_SYSTEM=%SystemRoot%\Sysnative"
echo.
echo WINDOWS UPDATE - LOKAAL GROEPSBELEID
echo WINDOWS UPDATE - LOCAL GROUP POLICY
echo.
if not exist "%WT_SYSTEM%\gpedit.msc" (
    echo gpedit.msc is niet beschikbaar. Dit is normaal op Windows Home.
    echo gpedit.msc is unavailable. This is normal on Windows Home.
    echo Gebruik menu 2, keuze 6 of 7 voor Windows Update.
    echo Use menu 2, option 6 or 7 for Windows Update.
    pause
    exit /b 0
)
if not exist "%WT_SYSTEM%\mmc.exe" (
    echo FOUT / ERROR: mmc.exe ontbreekt / missing.
    pause
    exit /b 1
)
echo Dit opent alleen de editor; het script wijzigt geen beleid.
echo This only opens the editor; the script changes no policy.
echo Wijzig uitsluitend eigen beleid op een onbeheerde privecomputer.
echo Only change your own policies on an unmanaged personal PC.
echo.
echo Computerconfiguratie / Computer Configuration
echo   Beheersjablonen / Administrative Templates
echo     Windows-onderdelen / Windows Components
echo       Windows Update
echo         Eindgebruikerservaring beheren / Manage end user experience
echo           Automatische updates configureren / Configure Automatic Updates
echo.
echo Niet geconfigureerd / Not Configured = standaard Windows-beleid.
echo Uitgeschakeld / Disabled = automatische updates uit; handmatig mogelijk.
echo Ingeschakeld / Enabled = automatische updates volgens gekozen beleid.
echo.
echo Lees hoofdstuk 28 van de TXT-handleiding voor alle stappen.
echo Read section 28 of the TXT manual for the complete instructions.
echo.
start "" "%WT_SYSTEM%\mmc.exe" "%WT_SYSTEM%\gpedit.msc"
if errorlevel 1 (
    echo FOUT / ERROR: editor kon niet worden geopend / could not open editor.
    pause
    exit /b 1
)
echo De editor is gestart als afzonderlijk venster, indien Windows dit toestaat.
echo The editor was launched separately, if allowed by Windows.
pause
exit /b 0
