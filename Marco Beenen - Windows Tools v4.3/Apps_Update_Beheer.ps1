# Windows Tools v4.3 - Marco Beenen
# WinGet updater. Compatible with Windows PowerShell 5.1.
param([string]$PackageId, [switch]$PackageMode, [switch]$SelfTest)
$ErrorActionPreference = 'Stop'
function Get-Result([int]$Code, [bool]$Bulk = $false) {
    switch ($Code) {
        0 { return 'SUCCESS' }
        -1978335189 { return 'SKIPPED' } # No applicable update
        -1978335153 { return 'SKIPPED' } # Version not newer
        -1978335152 { return 'SKIPPED' } # Unknown installed version
        -1978335212 { if ($Bulk) { return 'SKIPPED' }; return 'FAILED' }
        default { return 'FAILED' }
    }
}
function Get-Advice([int]$Code) {
    switch ($Code) {
        -1978335189 { 'Geen geschikte upgrade gevonden (0x8A15002B). Controleer taal, architectuur, installatietype of eigen updater.' }
        -1978335153 { 'De beschikbare versie is niet nieuwer dan de geinstalleerde versie.' }
        -1978335152 { 'De geinstalleerde versie is onbekend. Gebruik de eigen updater of controleer de versie handmatig.' }
        -1978335212 { 'Geen overeenkomstig pakket gevonden. Controleer de exacte pakket-ID en bron.' }
        -1978335210 { 'Meerdere pakketten gevonden. Controleer de exacte ID en bron.' }
        -1978335188 { 'De updateronde is gedeeltelijk mislukt. Bekijk de uitvoer per app in het rapport.' }
        -1978335173 { 'Een pakketbron heeft een interne REST-fout. Controleer internet en probeer later opnieuw.' }
        -1978335163 { 'Een pakketbron kan niet worden geopend. Controleer App Installer en de bron.' }
        -1978335157 { 'Een of meer pakketbronnen zijn niet bereikbaar.' }
        -1978335207 { 'Administratorrechten vereist. Start alleen opnieuw als administrator als de update dit vereist.' }
        -1978335174 { 'Geblokkeerd door groepsbeleid. Respecteer beheerinstellingen; neem contact op met IT.' }
        -1978335215 { 'Hashcontrole mislukt. Installeer niet geforceerd; wacht op een gecorrigeerd pakket.' }
        -1978335187 { 'Beveiligingscontrole mislukt. Omzeil deze controle niet.' }
        default { 'Controleer het rapport en de WinGet-logbestanden voor details.' }
    }
}
if ($SelfTest) {
    $cases = @(
        @{ Code=0; Bulk=$false; Want='SUCCESS' },
        @{ Code=-1978335189; Bulk=$false; Want='SKIPPED' },
        @{ Code=-1978335153; Bulk=$false; Want='SKIPPED' },
        @{ Code=-1978335152; Bulk=$false; Want='SKIPPED' },
        @{ Code=-1978335212; Bulk=$true; Want='SKIPPED' },
        @{ Code=-1978335212; Bulk=$false; Want='FAILED' },
        @{ Code=-1978335188; Bulk=$true; Want='FAILED' },
        @{ Code=-1978335215; Bulk=$false; Want='FAILED' }
    )
    foreach ($case in $cases) {
        if ((Get-Result $case.Code $case.Bulk) -ne $case.Want) { throw "Self-test failed: $($case.Code)" }
    }
    Write-Host "WinGet foutcode-zelftest: $($cases.Count) tests geslaagd."
    exit 0
}
function Test-PackageId([string]$Id) { return ($Id -cmatch '^[A-Za-z0-9._+-]{1,200}$' -and $Id -notmatch '^[-+]') }
if ($PackageMode -and -not (Test-PackageId $PackageId)) { Write-Host 'Ongeldige of ontbrekende pakket-ID.'; exit 2 }
$script:results = New-Object 'System.Collections.Generic.List[object]'
$script:report = $null
function Say([string]$Message) {
    Write-Host $Message
    if ($script:report) { Add-Content -LiteralPath $script:report -Value $Message -Encoding UTF8 }
}
function Invoke-WinGet([string[]]$CommandArgs) {
    Say ('> winget ' + ($CommandArgs -join ' '))
    # Native stderr is not a terminating PowerShell error in Windows PS 5.1.
    $ErrorActionPreference = 'Continue'
    $global:LASTEXITCODE = $null
    & $script:winget @CommandArgs 2>&1 | ForEach-Object {
        Write-Host ([string]$_)
        Add-Content -LiteralPath $script:report -Value ([string]$_) -Encoding UTF8 -ErrorAction Stop
    }
    if ($null -eq $global:LASTEXITCODE) { throw 'WinGet kon niet worden gestart.' }
    $code = [int]$global:LASTEXITCODE
    Say ('WinGet-code: {0} (0x{1:X8})' -f $code,$code)
    return $code
}
function Add-Result([string]$Name,[string]$Status,[string]$Code) {
    $script:results.Add([pscustomobject]@{Naam=$Name;Status=$Status;Code=$Code})
    Say "$Status | $Name | code $Code"
}
function App-Advice([string]$Id) {
    if ($Id -like 'Mozilla.Thunderbird*') {
        Say 'Thunderbird: Help > Over Thunderbird. Laat de eigen updater controleren; behoud taal en ESR-kanaal.'
        Say 'https://support.mozilla.org/nl/kb/thunderbird-bijwerken'
    } elseif ($Id -like 'Mozilla.Firefox*') {
        Say 'Firefox: Help > Over Firefox. Controleer via de eigen updater.'
    } elseif ($Id -like 'Google.Chrome*') {
        Say 'Chrome: menu > Help > Over Google Chrome.'
    } elseif ($Id -like 'Microsoft.Edge*') {
        Say 'Edge: Instellingen > Over Microsoft Edge.'
    } elseif ($Id -eq 'Blizzard.BattleNet') {
        Say 'Battle.net: open de launcher en gebruik zijn eigen updater.'
    } elseif ($Id -eq 'Discord.Discord') {
        Say 'Discord: sluit de app normaal af en start opnieuw om de eigen updater te laten controleren.'
    } else {
        Say 'Controleer het ingebouwde updatemenu of de officiele website van de leverancier.'
    }
}
function Show-Upgrades {
    $code = Invoke-WinGet @('upgrade','--include-unknown','--accept-source-agreements','--disable-interactivity','--verbose-logs')
    if ($code -in @(-1978335173,-1978335157,-1978335163)) {
        Say 'Bronfout; probeer de gewone winget-bron voor de lijst.'
        $code = Invoke-WinGet @('upgrade','--source','winget','--include-unknown','--accept-source-agreements','--disable-interactivity','--verbose-logs')
    }
    if ($code -notin @(0,-1978335189,-1978335212)) { Say (Get-Advice $code) }
}
function Update-One([string]$Id) {
    if ($Id -eq 'Blizzard.BattleNet') {
        App-Advice $Id
        Add-Result $Id 'SKIPPED' 'SELF-UPDATER'
        return
    }
    $cmd = @('upgrade','--id',$Id,'--exact','--accept-package-agreements','--accept-source-agreements','--disable-interactivity','--verbose-logs')
    $code = Invoke-WinGet $cmd
    if ($code -in @(-1978335173,-1978335157,-1978335163)) {
        Say 'Bronfout. Controleer de gewone winget-bron voor dezelfde exacte ID.'
        $code = Invoke-WinGet ($cmd + @('--source','winget'))
    }
    $status = Get-Result $code
    Add-Result $Id $status ([string]$code)
    if ($status -ne 'SUCCESS') {
        Say (Get-Advice $code)
        App-Advice $Id
        # Diagnostic only. Do not retry an incompatible installer.
        if ($code -in @(-1978335189,-1978335152,-1978335153)) {
            Say 'Geinstalleerde pakketgegevens (alleen lezen):'
            $null = Invoke-WinGet @('list','--id',$Id,'--exact','--accept-source-agreements','--disable-interactivity','--verbose-logs')
            Say 'Beschikbare pakketgegevens (alleen lezen):'
            $null = Invoke-WinGet @('show','--id',$Id,'--exact','--source','winget','--accept-source-agreements','--disable-interactivity','--verbose-logs')
        }
    }
}
function Update-Bulk {
    foreach ($source in @('winget','msstore')) {
        Say "Updateronde: $source"
        $code = Invoke-WinGet @('upgrade','--all','--source',$source,'--accept-package-agreements','--accept-source-agreements','--disable-interactivity','--verbose-logs')
        $status = Get-Result $code $true
        Add-Result "Ronde $source" $status ([string]$code)
        if ($status -ne 'SUCCESS') { Say (Get-Advice $code) }
    }
    Say 'Bulkresultaten zijn per bron, geen aantallen per app. De uitvoer per app staat hierboven/in het rapport.'
    Say 'Onbekende versies en pins worden niet geforceerd. Apps met een eigen updater en expliciete updates kunnen achterblijven.'
}
try {
    $desktop = [Environment]::GetFolderPath('Desktop')
    if ([string]::IsNullOrWhiteSpace($desktop)) { $desktop = $env:LOCALAPPDATA }
    $folder = Join-Path $desktop 'Computerdiagnose rapporten'
    New-Item -ItemType Directory -Path $folder -Force | Out-Null
    $script:report = Join-Path $folder ('Apps_Update_{0}_{1}.txt' -f (Get-Date -Format 'yyyyMMdd-HHmmss'),([guid]::NewGuid().ToString('N').Substring(0,8)))
    New-Item -ItemType File -Path $script:report | Out-Null
    Say 'WINDOWS TOOLS - APPS AUTOMATISCH UPDATEN - Marco Beenen'
    Say "Datum: $(Get-Date -Format s)"
    Say 'Sluit apps en sla documenten op. Installaties kunnen UAC of een eigen venster tonen.'
    Say 'Updates volgen normale WinGet-beveiliging en pinregels; geen force, geen hash-omzeiling, geen automatische herinstallatie.'
    $command = Get-Command winget.exe -CommandType Application -ErrorAction SilentlyContinue
    if (-not $command) { throw 'WinGet ontbreekt. Installeer of herstel App Installer via Microsoft Store.' }
    $script:winget = $command.Source
    $version = Invoke-WinGet @('--version')
    if ($version -ne 0) { throw 'WinGet start niet goed. Herstel of update App Installer.' }
    $null = Invoke-WinGet @('--info')
    $refresh = Invoke-WinGet @('source','update','--disable-interactivity','--verbose-logs')
    if ($refresh -ne 0) { Say 'Bronvernieuwing niet volledig gelukt; beschikbare brongegevens worden gebruikt.'; Say (Get-Advice $refresh) }
    if ($PackageMode) {
        Update-One $PackageId
    } else {
        Show-Upgrades
        while ($true) {
            Write-Host '[K] Kies een exacte pakket-ID  [A] Alle normale updates  [L] Lijst  [N] Stop'
            $choice = (Read-Host 'Keuze').Trim().ToUpperInvariant()
            if ($choice -eq 'N' -or $choice -eq '') { break }
            if ($choice -eq 'L') { Show-Upgrades; continue }
            if ($choice -eq 'A') {
                if ((Read-Host 'Installeer normale updates en accepteer pakketvoorwaarden? [J/N]') -eq 'J') { Update-Bulk }
                continue
            }
            if ($choice -eq 'K') {
                $id = (Read-Host 'Pakket-ID (Enter = terug)').Trim()
                if (-not $id) { continue }
                if (-not (Test-PackageId $id)) { Say 'Ongeldige pakket-ID.'; continue }
                if ((Read-Host "Werk $id bij en accepteer pakketvoorwaarden? [J/N]") -eq 'J') { Update-One $id }
                continue
            }
            Say 'Ongeldige keuze.'
        }
    }
    Say '--- SAMENVATTING: gekozen pakketten of bulk-rondes ---'
    foreach ($item in $script:results) { Say ("{0} | {1} | {2}" -f $item.Status,$item.Naam,$item.Code) }
    $success = @($script:results | Where-Object Status -eq 'SUCCESS').Count
    $skipped = @($script:results | Where-Object Status -eq 'SKIPPED').Count
    $failed = @($script:results | Where-Object Status -eq 'FAILED').Count
    Say "Geslaagd: $success | Overgeslagen: $skipped | Mislukt: $failed"
    Say "Rapport: $script:report"
    Say 'WinGet-logmap: zie winget --info in het rapport. Controleer persoonlijke gegevens voor delen.'
    if ($failed -gt 0) { exit 1 }
    if ($skipped -gt 0) { exit 3 }
    exit 0
} catch {
    Write-Host ('FOUT: ' + $_.Exception.Message) -ForegroundColor Red
    if ($script:report) { Write-Host "Rapport: $script:report" }
    exit 1
}
