@echo off
setlocal EnableExtensions DisableDelayedExpansion
set "ERRORLEVEL="
title Automatisch uitschakelen annuleren - Marco Beenen
echo Gemaakt door Marco Beenen - Windows Tools v5.0

"%SystemRoot%\System32\shutdown.exe" /a >nul 2>&1
set "SHUTDOWN_CODE=%errorlevel%"
if "%SHUTDOWN_CODE%"=="0" (
    echo De geplande uitschakeling is geannuleerd.
    pause
    exit /b 0
)
if "%SHUTDOWN_CODE%"=="1116" (
    echo Windows meldt dat er geen geplande uitschakeling actief is.
    pause
    exit /b 0
)

echo De geplande uitschakeling kon niet worden geannuleerd. Windows-foutcode: %SHUTDOWN_CODE%.
echo Sla uw werk direct op als er nog een uitschakeling kan volgen.
pause
exit /b %SHUTDOWN_CODE%
