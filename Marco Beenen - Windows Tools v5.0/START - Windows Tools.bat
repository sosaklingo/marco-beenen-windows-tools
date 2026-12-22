@echo off
setlocal EnableExtensions DisableDelayedExpansion

:language
title Windows Tools v5.0 - Marco Beenen
cls
echo ================================================================
echo                   MARCO BEENEN - WINDOWS TOOLS v5.0
echo ================================================================
echo.
echo   [1] Nederlands
echo   [2] English
echo   [0] Afsluiten / Exit
echo.
choice /c 120 /n /m "Taal / Language [1/2/0]: "
if not errorlevel 1 exit /b 0
if errorlevel 4 exit /b 1
if errorlevel 3 exit /b 0
if errorlevel 2 (
    set "WT_LANGUAGE=EN"
    set "WT_MANUAL=Windows Tools User Guide - Marco Beenen.pdf"
    set "WT_CONFIRM_KEYS=YN"
) else (
    set "WT_LANGUAGE=NL"
    set "WT_MANUAL=Handleiding computer testen - Marco Beenen.pdf"
    set "WT_CONFIRM_KEYS=JN"
)

:menu
title Windows Tools v5.0 - Marco Beenen
cls
if "%WT_LANGUAGE%"=="EN" (
    echo ================================================================
    echo                   MARCO BEENEN - WINDOWS TOOLS
    echo      Testing, diagnostics and maintenance for Windows v5.0
    echo ================================================================
    echo.
    echo   [1] Diagnosis and tests
    echo   [2] Maintenance and security
    echo   [3] Windows tools and devices
    echo   [4] Reports and information
    echo   [5] Other tools and power
    echo   [6] Advanced - risk of data loss
    echo   [L] Change language
    echo   [0] Exit
    echo.
    set "WT_MENU_PROMPT=Choose a section [1-6/L/0]: "
) else (
    echo ================================================================
    echo                      MARCO BEENEN - WINDOWS TOOLS
    echo             Compleet test-, diagnose- en onderhoudspakket v5.0
    echo ================================================================
    echo.
    echo   [1] Diagnose en tests
    echo   [2] Onderhoud en beveiliging
    echo   [3] Windows-hulpmiddelen en apparaten
    echo   [4] Rapporten en informatie
    echo   [5] Overig en energie
    echo   [6] Geavanceerd - risico op gegevensverlies
    echo   [L] Taal wijzigen
    echo   [0] Afsluiten
    echo.
    set "WT_MENU_PROMPT=Kies een onderdeel [1-6/L/0]: "
)
choice /c 123456L0 /n /m "%WT_MENU_PROMPT%"
if not errorlevel 1 exit /b 0
if errorlevel 9 exit /b 1
if errorlevel 8 exit /b 0
if errorlevel 7 goto language
if errorlevel 6 goto menu_advanced
if errorlevel 5 goto menu_other
if errorlevel 4 goto rpt
if errorlevel 3 goto menu_windows
if errorlevel 2 goto menu_maintenance
goto menu_diagnostics

:menu_diagnostics
cls
if "%WT_LANGUAGE%"=="EN" (
    echo ================================================================
    echo                       DIAGNOSIS AND TESTS
    echo ================================================================
    echo.
    echo   [1] Full computer diagnosis
    echo   [2] Quick hardware check
    echo   [3] Detailed disk check
    echo   [4] Quick disk health check
    echo   [5] Open Windows Memory Diagnostic
    echo   [6] Network stability test
    echo   [7] Create a Wi-Fi report
    echo   [8] Check laptop battery and power
    echo   [9] Temperature and stress test guide
    echo   [A] Manual hardware checklist
    echo   [B] Check startup programs
    echo   [C] Windows performance report
    echo   [D] RDP Wrapper diagnosis ^(read-only^)
    echo   [E] Fan Control test and guides
    echo   [0] Back to the main menu
    echo.
    set "WT_MENU_PROMPT=Choose an option [1-9/A-E/0]: "
) else (
    echo ================================================================
    echo                        DIAGNOSE EN TESTS
    echo ================================================================
    echo.
    echo   [1] Volledige computerdiagnose
    echo   [2] Snelle hardwarecontrole
    echo   [3] Uitgebreide schijfcontrole
    echo   [4] Schijfgezondheid snel controleren
    echo   [5] Volledige geheugentest openen
    echo   [6] Netwerkstabiliteitstest
    echo   [7] Wifi-rapport maken
    echo   [8] Laptopaccu en energie controleren
    echo   [9] Temperatuur- en stresstesthandleiding
    echo   [A] Handmatige hardwarechecklist
    echo   [B] Opstartprogramma's controleren
    echo   [C] Windows-prestatierapport
    echo   [D] RDP Wrapper-diagnose ^(alleen lezen^)
    echo   [E] Fan Control-test en handleidingen
    echo   [0] Terug naar hoofdmenu
    echo.
    set "WT_MENU_PROMPT=Maak een keuze [1-9/A-E/0]: "
)
choice /c 123456789ABCDE0 /n /m "%WT_MENU_PROMPT%"
if not errorlevel 1 exit /b 0
if errorlevel 16 exit /b 1
if errorlevel 15 goto menu
if errorlevel 14 (
    call "%~dp0fan_control_test.bat"
    goto menu_diagnostics
)
if errorlevel 13 (
    call "%~dp0START_RDP_CONTROLE.cmd"
    goto menu_diagnostics
)
if errorlevel 12 (
    call "%~dp0windows_prestatierapport_openen.bat"
    goto menu_diagnostics
)
if errorlevel 11 (
    call "%~dp0opstartprogrammas_controle.bat"
    goto menu_diagnostics
)
if errorlevel 10 (
    call "%~dp0handmatige_hardware_checklist.bat"
    goto menu_diagnostics
)
if errorlevel 9 (
    call "%~dp0temperatuur_en_stresstest_handleiding.bat"
    goto menu_diagnostics
)
if errorlevel 8 (
    call "%~dp0laptop_accu_en_energiecontrole.bat"
    goto menu_diagnostics
)
if errorlevel 7 (
    call "%~dp0wifi_rapport_maken.bat"
    goto menu_diagnostics
)
if errorlevel 6 (
    call "%~dp0netwerk_stabiliteitstest.bat"
    goto menu_diagnostics
)
if errorlevel 5 (
    call "%~dp0volledige_geheugentest_openen.bat"
    goto menu_diagnostics
)
if errorlevel 4 (
    call "%~dp0schijfgezondheid_controleren.bat"
    goto menu_diagnostics
)
if errorlevel 3 (
    call "%~dp0uitgebreide_schijfcontrole.bat"
    goto menu_diagnostics
)
if errorlevel 2 (
    call "%~dp0test_cpu_gpu_geheugen_schijf.bat"
    goto menu_diagnostics
)
call "%~dp0Volledige Computerdiagnose - Marco Beenen.bat"
goto menu_diagnostics

:menu_maintenance
cls
if "%WT_LANGUAGE%"=="EN" (
    echo ================================================================
    echo                     MAINTENANCE AND SECURITY
    echo ================================================================
    echo.
    echo   [1] Update apps
    echo   [2] Repair Windows with DISM and SFC
    echo   [3] Microsoft Defender scan
    echo   [4] Windows restore points and backup
    echo   [5] Safe Windows cleanup
    echo   [6] Enable Windows Update
    echo   [7] Disable Windows Update
    echo   [8] Check TPM, Secure Boot and BitLocker
    echo   [9] Back up third-party drivers
    echo   [0] Back to the main menu
    echo.
    set "WT_MENU_PROMPT=Choose an option [1-9/0]: "
) else (
    echo ================================================================
    echo                   ONDERHOUD EN BEVEILIGING
    echo ================================================================
    echo.
    echo   [1] Apps automatisch updaten
    echo   [2] Windows repareren met DISM en SFC
    echo   [3] Microsoft Defender-scan
    echo   [4] Windows-herstelpunten en back-up
    echo   [5] Veilige Windows-opschoning
    echo   [6] Windows Update inschakelen
    echo   [7] Windows Update uitschakelen
    echo   [8] TPM, Secure Boot en BitLocker controleren
    echo   [9] Back-up van externe drivers maken
    echo   [0] Terug naar hoofdmenu
    echo.
    set "WT_MENU_PROMPT=Maak een keuze [1-9/0]: "
)
choice /c 1234567890 /n /m "%WT_MENU_PROMPT%"
if not errorlevel 1 exit /b 0
if errorlevel 11 exit /b 1
if errorlevel 10 goto menu
if errorlevel 9 (
    call "%~dp0drivers_backup_maken.bat"
    goto menu_maintenance
)
if errorlevel 8 (
    call "%~dp0beveiligingsstatus_controleren.bat"
    goto menu_maintenance
)
if errorlevel 7 (
    call "%~dp0Windows_Updates_UIT.bat"
    goto menu_maintenance
)
if errorlevel 6 (
    call "%~dp0Windows_Updates_AAN.bat"
    goto menu_maintenance
)
if errorlevel 5 (
    call "%~dp0veilige_windows_opschoning.bat"
    goto menu_maintenance
)
if errorlevel 4 goto herstel
if errorlevel 3 (
    call "%~dp0windows_defender_scan.bat"
    goto menu_maintenance
)
if errorlevel 2 (
    call "%~dp0windows_repareren.bat"
    goto menu_maintenance
)
call "%~dp0apps_automatisch_updaten.bat"
goto menu_maintenance

:herstel
cls
if "%WT_LANGUAGE%"=="EN" (
    echo ================================================================
    echo                         WINDOWS RECOVERY
    echo ================================================================
    echo.
    echo   [1] Create a Windows restore point
    echo   [2] Open System Protection
    echo   [3] Save a list of restore points
    echo   [4] Open Windows Backup
    echo   [0] Back to Maintenance and security
    echo.
    echo Use System Protection to manage restore points.
    echo Select System Restore to choose an existing restore point.
    echo.
    set "WT_MENU_PROMPT=Choose an option [1-4/0]: "
) else (
    echo ================================================================
    echo                         WINDOWS-HERSTEL
    echo ================================================================
    echo.
    echo   [1] Windows-herstelpunt maken
    echo   [2] Windows-herstelpunt openen
    echo   [3] Herstelpuntenoverzicht opslaan
    echo   [4] Windows Back-up openen
    echo   [0] Terug naar Onderhoud en beveiliging
    echo.
    echo Via Systeembeveiliging kunt u herstelpunten beheren en
    echo met de knop Systeemherstel een bestaand herstelpunt kiezen.
    echo.
    set "WT_MENU_PROMPT=Maak een keuze [1-4/0]: "
)
choice /c 12340 /n /m "%WT_MENU_PROMPT%"
if not errorlevel 1 exit /b 0
if errorlevel 6 exit /b 1
if errorlevel 5 goto menu_maintenance
if errorlevel 4 (
    call "%~dp0open_windows_backup.bat"
    goto herstel
)
if errorlevel 3 (
    call "%~dp0herstelpunten_overzicht_opslaan.bat"
    goto herstel
)
if errorlevel 2 (
    call "%~dp0open_systeembeveiliging.bat"
    goto herstel
)
call "%~dp0herstelpunt_maken.bat"
goto herstel

:menu_windows
cls
if "%WT_LANGUAGE%"=="EN" (
    echo ================================================================
    echo                    WINDOWS TOOLS AND DEVICES
    echo ================================================================
    echo.
    echo   [1] Reliability Monitor
    echo   [2] Event Viewer
    echo   [3] Resource Monitor
    echo   [4] Computer Management
    echo   [5] Windows Tools
    echo   [6] Local Security Policy
    echo   [7] Command Prompt as administrator
    echo   [8] Create a recovery drive
    echo   [9] Classic Sound panel - Playback tab
    echo   [A] Open Device Manager
    echo   [B] Open Windows Update
    echo   [C] Open Startup apps
    echo   [D] Open Windows troubleshooters
    echo   [E] Open Task Manager
    echo   [F] Open Windows Security
    echo   [G] Open Network Connections
    echo   [0] Back to the main menu
    echo.
    set "WT_MENU_PROMPT=Choose an option [1-9/A-G/0]: "
) else (
    echo ================================================================
    echo              WINDOWS-HULPMIDDELEN EN APPARATEN
    echo ================================================================
    echo.
    echo   [1] Betrouwbaarheidsgeschiedenis
    echo   [2] Windows-logboeken
    echo   [3] Broncontrole
    echo   [4] Computerbeheer
    echo   [5] Systeembeheer
    echo   [6] Lokaal beveiligingsbeleid
    echo   [7] Opdrachtprompt als administrator
    echo   [8] Herstelstation maken
    echo   [9] Klassiek geluidsmenu - tabblad Afspelen
    echo   [A] Apparaatbeheer direct openen
    echo   [B] Windows Update openen
    echo   [C] Opstart-apps openen
    echo   [D] Windows-probleemoplossers openen
    echo   [E] Taakbeheer openen
    echo   [F] Windows-beveiliging openen
    echo   [G] Netwerkverbindingen openen
    echo   [0] Terug naar hoofdmenu
    echo.
    set "WT_MENU_PROMPT=Maak een keuze [1-9/A-G/0]: "
)
choice /c 123456789ABCDEFG0 /n /m "%WT_MENU_PROMPT%"
if not errorlevel 1 exit /b 0
if errorlevel 18 exit /b 1
if errorlevel 17 goto menu
if errorlevel 16 (
    call "%~dp0open_netwerkverbindingen.bat"
    goto menu_windows
)
if errorlevel 15 (
    call "%~dp0open_windows_beveiliging.bat"
    goto menu_windows
)
if errorlevel 14 (
    call "%~dp0open_taakbeheer.bat"
    goto menu_windows
)
if errorlevel 13 (
    call "%~dp0open_probleemoplossers.bat"
    goto menu_windows
)
if errorlevel 12 (
    call "%~dp0open_opstartapps.bat"
    goto menu_windows
)
if errorlevel 11 (
    call "%~dp0open_windows_update.bat"
    goto menu_windows
)
if errorlevel 10 (
    call "%~dp0open_apparaatbeheer.bat"
    goto menu_windows
)
if errorlevel 9 (
    call "%~dp0open_geluidsapparaten.bat"
    goto menu_windows
)
if errorlevel 8 (
    call "%~dp0open_recovery_drive.bat"
    goto menu_windows
)
if errorlevel 7 (
    call "%~dp0open_command_prompt_admin.bat"
    goto menu_windows
)
if errorlevel 6 (
    call "%~dp0open_local_security_policy.bat"
    goto menu_windows
)
if errorlevel 5 (
    call "%~dp0open_systeembeheer.bat"
    goto menu_windows
)
if errorlevel 4 (
    call "%~dp0open_computer_management.bat"
    goto menu_windows
)
if errorlevel 3 (
    call "%~dp0open_resource_monitor.bat"
    goto menu_windows
)
if errorlevel 2 (
    call "%~dp0open_logboeken.bat"
    goto menu_windows
)
call "%~dp0open_betrouwbaarheidsgeschiedenis.bat"
goto menu_windows

:rpt
cls
if "%WT_LANGUAGE%"=="EN" (
    echo ================================================================
    echo                     REPORTS AND INFORMATION
    echo ================================================================
    echo.
    echo   [1] Open the reports folder
    echo   [2] Open the English PDF guide
    echo   [3] Save system information
    echo   [4] Create a crash and blue-screen report
    echo   [5] Run the Windows Tools self-test
    echo   [0] Back to the main menu
    echo.
    set "WT_MENU_PROMPT=Choose an option [1-5/0]: "
) else (
    echo ================================================================
    echo                    RAPPORTEN EN INFORMATIE
    echo ================================================================
    echo.
    echo   [1] Centrale rapportenmap openen
    echo   [2] PDF-handleiding openen
    echo   [3] Systeeminformatie opslaan
    echo   [4] Crash- en blauwschermrapport maken
    echo   [5] Windows Tools-zelftest uitvoeren
    echo   [0] Terug naar hoofdmenu
    echo.
    set "WT_MENU_PROMPT=Maak een keuze [1-5/0]: "
)
choice /c 123450 /n /m "%WT_MENU_PROMPT%"
if not errorlevel 1 exit /b 0
if errorlevel 7 exit /b 1
if errorlevel 6 goto menu
if errorlevel 5 (
    call "%~dp0pakket_zelftest.bat"
    goto rpt
)
if errorlevel 4 (
    call "%~dp0crash_en_blauwschermrapport_maken.bat"
    goto rpt
)
if errorlevel 3 (
    call "%~dp0systeeminformatie_opslaan.bat"
    goto rpt
)
if errorlevel 2 (
    call :open_manual
    goto rpt
)
call "%~dp0open_rapportenmap.bat"
goto rpt

:menu_other
cls
if "%WT_LANGUAGE%"=="EN" (
    echo ================================================================
    echo                      OTHER TOOLS AND POWER
    echo ================================================================
    echo.
    echo   [1] Shut down the computer after 10 minutes
    echo   [2] Set a shutdown timer in minutes
    echo   [3] Cancel a scheduled shutdown
    echo   [0] Back to the main menu
    echo.
    set "WT_MENU_PROMPT=Choose an option [1/2/3/0]: "
) else (
    echo ================================================================
    echo                       OVERIG EN ENERGIE
    echo ================================================================
    echo.
    echo   [1] Computer uitschakelen na 10 minuten
    echo   [2] Uitschakelen na een zelfgekozen aantal minuten
    echo   [3] Geplande uitschakeling annuleren
    echo   [0] Terug naar hoofdmenu
    echo.
    set "WT_MENU_PROMPT=Maak een keuze [1/2/3/0]: "
)
choice /c 1230 /n /m "%WT_MENU_PROMPT%"
if not errorlevel 1 exit /b 0
if errorlevel 5 exit /b 1
if errorlevel 4 goto menu
if errorlevel 3 (
    call "%~dp0annuleer_uitschakelen.bat"
    goto menu_other
)
if errorlevel 2 (
    call "%~dp0uitschakelen_na_eigen_aantal_minuten.bat"
    goto menu_other
)
call "%~dp0uitschakelen_na_10_minuten.bat"
goto menu_other

:menu_advanced
cls
if "%WT_LANGUAGE%"=="EN" (
    echo ================================================================
    echo                   ADVANCED - USE WITH CAUTION
    echo ================================================================
    echo.
    echo   [1] Format physical Disk 2 ^(ERASES ALL DATA^)
    echo   [0] Back to the main menu
    echo.
    set "WT_MENU_PROMPT=Choose an option [1/0]: "
) else (
    echo ================================================================
    echo                  GEAVANCEERD - EXTRA VOORZICHTIG
    echo ================================================================
    echo.
    echo   [1] Fysieke schijf 2 formatteren ^(WIST ALLE GEGEVENS^)
    echo   [0] Terug naar hoofdmenu
    echo.
    set "WT_MENU_PROMPT=Maak een keuze [1/0]: "
)
choice /c 10 /n /m "%WT_MENU_PROMPT%"
if not errorlevel 1 exit /b 0
if errorlevel 3 exit /b 1
if errorlevel 2 goto menu

echo.
echo ================================================================
if "%WT_LANGUAGE%"=="EN" (
    echo Use format-disk-2.bat only if you understand DiskPart and its risks.
    echo Verify the model, capacity and volumes of physical Disk 2 first.
    echo Physical Disk 2 is different from the D: drive letter.
    echo This operation erases ALL partitions and files on Disk 2.
    echo The safety check uses Dutch. If anything is unclear, choose N.
    set "WT_MENU_PROMPT=Do you understand the risk and want to open the safety check? [Y/N]: "
) else (
    echo GEBRUIK format-disk-2.bat NIET ZOMAAR.
    echo Gebruik dit bestand alleen als u DiskPart en de risico's begrijpt.
    echo Controleer het model, de capaciteit en de volumes van fysieke schijf 2.
    echo Fysieke schijf 2 is iets anders dan station D:.
    echo ALLE partities en bestanden op schijf 2 worden gewist.
    echo Kies N als u ergens over twijfelt.
    set "WT_MENU_PROMPT=Begrijpt u het risico en wilt u de veiligheidscontrole openen? [J/N]: "
)
echo ================================================================
echo.
choice /c %WT_CONFIRM_KEYS% /n /m "%WT_MENU_PROMPT%"
if not errorlevel 1 goto menu_advanced
if errorlevel 2 goto menu_advanced
call "%~dp0format-disk-2.bat"
goto menu_advanced

:open_manual
if not exist "%~dp0%WT_MANUAL%" goto manual_error
start "" "%~dp0%WT_MANUAL%"
if not errorlevel 1 exit /b 0

:manual_error
if "%WT_LANGUAGE%"=="EN" (
    echo The guide could not be opened. Extract the entire ZIP and open "%WT_MANUAL%".
) else (
    echo De handleiding kon niet worden geopend. Pak de volledige ZIP uit en open "%WT_MANUAL%".
)
pause
exit /b 1
