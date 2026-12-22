@echo off
setlocal EnableExtensions DisableDelayedExpansion
title Fan Control - Marco Beenen
set "FAN_LANGUAGE=NL"
if /i "%WT_LANGUAGE%"=="NL" goto menu
if /i "%WT_LANGUAGE%"=="EN" (
    set "FAN_LANGUAGE=EN"
    goto menu
)

:language
cls
echo ================================================================
echo                         FAN CONTROL
echo ================================================================
echo.
echo   [1] Nederlands
echo   [2] English
echo   [0] Terug / Back
echo.
choice /c 120 /n /m "Taal / Language [1/2/0]: "
if not errorlevel 1 exit /b 0
if errorlevel 4 exit /b 1
if errorlevel 3 exit /b 0
if errorlevel 2 (
    set "FAN_LANGUAGE=EN"
) else (
    set "FAN_LANGUAGE=NL"
)

:menu
cls
echo ================================================================
echo                         FAN CONTROL
echo ================================================================
echo.
if "%FAN_LANGUAGE%"=="EN" (
    echo Read the guide before testing. Keep CPU and GPU cooling and any
    echo pump active. Check temperatures and test one known case fan at a time.
    echo.
    echo   [1] Open the Dutch guide
    echo   [2] Open the English guide
    echo   [3] Open installed Fan Control
    echo   [4] Open the official download page
    echo   [5] Change language
    echo   [0] Back
    echo.
    set "FAN_PROMPT=Choose an option"
) else (
    echo Lees eerst de handleiding. Laat CPU-, GPU- en pompkoeling actief.
    echo Houd de temperaturen in de gaten en test een behuizingsventilator tegelijk.
    echo.
    echo   [1] Open de Nederlandse handleiding
    echo   [2] Open de Engelse handleiding
    echo   [3] Start Fan Control
    echo   [4] Open de officiele downloadpagina
    echo   [5] Taal wijzigen
    echo   [0] Terug
    echo.
    set "FAN_PROMPT=Maak een keuze"
)
choice /c 123450 /n /m "%FAN_PROMPT% [1-5/0]: "
if not errorlevel 1 exit /b 0
if errorlevel 7 exit /b 1
if errorlevel 6 exit /b 0
if errorlevel 5 goto language
if errorlevel 4 goto download
if errorlevel 3 goto fan_control
if errorlevel 2 (
    call :open_guide "Fan_Control_Troubleshooting_EN.pdf"
    goto menu
)
call :open_guide "Fan_Control_Handleiding_NL.pdf"
goto menu

:open_guide
if not exist "%~dp0%~1" (
    if "%FAN_LANGUAGE%"=="EN" (
        echo This guide is missing. Extract the entire ZIP again.
    ) else (
        echo De handleiding ontbreekt. Pak de volledige ZIP opnieuw uit.
    )
    pause
    exit /b 1
)
start "" "%~dp0%~1"
if not errorlevel 1 exit /b 0
if "%FAN_LANGUAGE%"=="EN" (
    echo The guide could not be opened. Open "%~1" from the package folder.
) else (
    echo De handleiding kon niet worden geopend. Open "%~1" zelf vanuit de pakketmap.
)
pause
exit /b 1

:fan_control
set "FAN_DIR="
if defined ProgramW6432 if exist "%ProgramW6432%\FanControl\FanControl.exe" set "FAN_DIR=%ProgramW6432%\FanControl"
if not defined FAN_DIR if defined ProgramFiles if exist "%ProgramFiles%\FanControl\FanControl.exe" set "FAN_DIR=%ProgramFiles%\FanControl"
if not defined FAN_DIR if defined ProgramFiles(x86) if exist "%ProgramFiles(x86)%\FanControl\FanControl.exe" set "FAN_DIR=%ProgramFiles(x86)%\FanControl"
if not defined FAN_DIR goto not_found
start "" /d "%FAN_DIR%" "%FAN_DIR%\FanControl.exe"
if not errorlevel 1 goto menu
if "%FAN_LANGUAGE%"=="EN" (
    echo Fan Control could not start. Check the installation and try again.
) else (
    echo Fan Control kon niet starten. Controleer de installatie en probeer het opnieuw.
)
pause
goto menu

:not_found
if "%FAN_LANGUAGE%"=="EN" (
    echo Fan Control was not found in the standard installation folders.
    echo For a portable or custom installation, open FanControl.exe yourself.
    echo Use option 4 to open the official download page.
) else (
    echo Fan Control is niet gevonden in de gebruikelijke installatiemappen.
    echo Start een draagbare of aangepaste installatie zelf via FanControl.exe.
    echo Kies optie 4 om de officiele downloadpagina te openen.
)
pause
goto menu

:download
start "" "https://getfancontrol.com/"
if not errorlevel 1 goto menu
if "%FAN_LANGUAGE%"=="EN" (
    echo Open https://getfancontrol.com/ in your browser.
) else (
    echo Open https://getfancontrol.com/ in uw browser.
)
pause
goto menu
