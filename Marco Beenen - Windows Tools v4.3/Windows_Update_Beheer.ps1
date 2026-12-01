# Windows Tools v4.3 - Marco Beenen
# Windows Update: private computers only. Windows PowerShell 5.1.
param([ValidateSet('Enable','Disable')][string]$Mode = 'Enable')
$ErrorActionPreference = 'Stop'
$root = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate'
$au = Join-Path $root 'AU'
$regRoot = 'HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate'
$identity = [Security.Principal.WindowsIdentity]::GetCurrent()
$principal = New-Object Security.Principal.WindowsPrincipal($identity)
if (-not $principal.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) {
    Write-Host 'Administratorrechten nodig / Administrator rights required.'
    exit 1
}
function Show-State {
    Write-Host "`n--- Windows Update status ---"
    foreach ($path in @($regRoot,'HKLM\SOFTWARE\Microsoft\PolicyManager\current\device\Update')) {
        Write-Host $path
        if (Test-Path -LiteralPath ('Registry::HKEY_LOCAL_MACHINE\' + $path.Substring(5))) {
            & reg.exe query $path /s
            if ($LASTEXITCODE -ne 0) { throw 'Registercontrole mislukt / Registry query failed.' }
        } else { Write-Host 'Niet aanwezig / Not present.' }
    }
    Get-CimInstance Win32_Service -Filter "Name='wuauserv' OR Name='UsoSvc'" |
        Select-Object Name, State, StartMode | Format-Table -AutoSize | Out-Host
}
function Assert-PersonalPC {
    $cs = Get-CimInstance Win32_ComputerSystem
    $join = (& dsregcmd.exe /status | Out-String)
    if ($LASTEXITCODE -ne 0 -or $join -notmatch '(?im)^\s*DomainJoined\s*:\s*(YES|NO)\s*$' -or
        $join -notmatch '(?im)^\s*AzureAdJoined\s*:\s*(YES|NO)\s*$') {
        throw 'Apparaatbeheer niet betrouwbaar te controleren / Cannot verify device management.'
    }
    $mdm = @(Get-ScheduledTask | Where-Object { $_.TaskPath -like '\Microsoft\Windows\EnterpriseMgmt\*' })
    if ($cs.PartOfDomain -or $join -match '(?im)^\s*(DomainJoined|AzureAdJoined|WorkplaceJoined)\s*:\s*YES\s*$' -or $mdm.Count -gt 0) {
        throw 'Mogelijk beheerd apparaat; niets gewijzigd / Possibly managed device; no changes made. Contact IT.'
    }
    # This is a conservative heuristic, not proof that no management exists.
    Write-Host 'Controleer Instellingen > Accounts > Toegang tot werk of school.'
    Write-Host 'Check Settings > Accounts > Access work or school.'
    Write-Host 'Alleen voor eigen, onbeheerde pc. Only for your own unmanaged PC.'
    if ((Read-Host 'Typ PRIVATE om dit te bevestigen / Type PRIVATE to confirm') -cne 'PRIVATE') {
        return $false
    }
    return $true
}
function Save-Backup {
    $desktop = [Environment]::GetFolderPath('Desktop')
    $dir = Join-Path (Join-Path $desktop 'Computerdiagnose rapporten') ('WindowsUpdate-backup-' + (Get-Date -Format 'yyyyMMdd-HHmmss') + '-' + [guid]::NewGuid().ToString('N'))
    New-Item -ItemType Directory -Path $dir -Force | Out-Null
    if (Test-Path -LiteralPath $root) {
        & reg.exe export $regRoot (Join-Path $dir 'WindowsUpdate-policy.reg') /y
        if ($LASTEXITCODE -ne 0) { throw 'Registerback-up mislukt / Registry backup failed.' }
    } else {
        'WindowsUpdate policy key absent before change.' | Set-Content -LiteralPath (Join-Path $dir 'policy-absent.txt')
    }
    foreach ($service in @('wuauserv','UsoSvc')) {
        & reg.exe export "HKLM\SYSTEM\CurrentControlSet\Services\$service" (Join-Path $dir "$service.reg") /y
        if ($LASTEXITCODE -ne 0) { throw "Service backup failed: $service" }
    }
    Write-Host "Back-up / Backup: $dir"
}
function Get-NoAuto {
    if (Test-Path -LiteralPath $au) {
        $key = Get-Item -LiteralPath $au
        if ($key.GetValueNames() -contains 'NoAutoUpdate') {
            if ($key.GetValueKind('NoAutoUpdate') -ne [Microsoft.Win32.RegistryValueKind]::DWord) {
                throw 'Onverwacht registertype / Unexpected registry value type.'
            }
            return $key.GetValue('NoAutoUpdate')
        }
    }
    return $null
}
function Remove-EmptyKey([string]$Path) {
    if (Test-Path -LiteralPath $Path) {
        $key = Get-Item -LiteralPath $Path
        if ($key.ValueCount -eq 0 -and $key.SubKeyCount -eq 0) {
            Remove-Item -LiteralPath $Path -ErrorAction Stop
        }
    }
}
try {
    Show-State
    if ($Mode -eq 'Disable') {
        Write-Host 'Aanbevolen / Recommended: gebruik de tijdelijke Windows-pauze / use Windows pause.'
        Write-Host '[1] Open Windows Update (pause manually)'
        Write-Host '[2] Automatic updates OFF via local policy (security risk)'
        Write-Host '[0] Cancel / Annuleren'
    } else {
        Write-Host '[1] Open Windows Update (resume manually)'
        Write-Host '[2] Automatic updates ON: remove legacy local NoAutoUpdate policy'
        Write-Host '[0] Cancel / Annuleren'
    }
    $selection = Read-Host 'Keuze / Choice'
    if ($selection -eq '0') { exit 0 }
    if ($selection -eq '1') { Start-Process 'ms-settings:windowsupdate'; exit 0 }
    if ($selection -ne '2') { throw 'Ongeldige keuze / Invalid choice.' }
    if (-not (Assert-PersonalPC)) { Write-Host 'Annuleren / Cancelled.'; exit 0 }
    $old = Get-NoAuto
    if ($null -ne $old -and $old -notin @(0,1)) { throw 'Onverwachte waarde / Unexpected NoAutoUpdate value.' }
    if ($Mode -eq 'Disable') {
        if (@(Get-CimInstance Win32_Service -Filter "Name='wuauserv' OR Name='UsoSvc'" | Where-Object StartMode -eq 'Disabled').Count -gt 0) {
            throw 'Service uitgeschakeld. Gebruik eerst AAN / Service disabled. Run Enable first.'
        }
        Write-Host 'Beveiligingsupdates kunnen uitblijven. Security updates may be missed.'
        Write-Host 'Deze beleidsregel blijft actief tot herstel. This policy persists until restored.'
        if ((Read-Host 'Typ OFF om automatische updates uit te schakelen / Type OFF') -cne 'OFF') { exit 0 }
        Save-Backup
        if (-not (Test-Path -LiteralPath $root)) { New-Item -Path $root | Out-Null }
        if (-not (Test-Path -LiteralPath $au)) { New-Item -Path $au | Out-Null }
        New-ItemProperty -LiteralPath $au -Name NoAutoUpdate -PropertyType DWord -Value 1 -Force | Out-Null
        if ((Get-NoAuto) -ne 1) { throw 'Verificatie mislukt / Verification failed.' }
        Write-Host 'NoAutoUpdate=1 ingesteld. Services zijn niet gewijzigd.'
        Write-Host 'NoAutoUpdate=1 set. Services unchanged. Manual updating may remain available.'
    } else {
        Write-Host 'Verwijder alleen NoAutoUpdate dat u zelf of deze toolkit heeft ingesteld.'
        Write-Host 'Remove only NoAutoUpdate that you or this toolkit previously set.'
        Write-Host 'Andere beleidssleutels blijven behouden / Other policies are preserved.'
        if ((Read-Host 'Typ ON om dit te bevestigen / Type ON to confirm') -cne 'ON') { exit 0 }
        $disabled = @(Get-CimInstance Win32_Service -Filter "Name='wuauserv' OR Name='UsoSvc'" | Where-Object StartMode -eq 'Disabled')
        $repairServices = $false
        if ($disabled.Count -gt 0) {
            Write-Host 'De oude toolkit kon deze services uitschakelen / The old toolkit could disable these services.'
            $repairServices = (Read-Host 'Alleen indien zelf uitgeschakeld: typ REPAIR / Type REPAIR only if you disabled them yourself') -ceq 'REPAIR'
        }
        Save-Backup
        if ($null -ne $old) {
            Remove-ItemProperty -LiteralPath $au -Name NoAutoUpdate
            Remove-EmptyKey $au
            Remove-EmptyKey $root
        }
        if ($null -ne (Get-NoAuto)) { throw 'NoAutoUpdate is nog aanwezig / NoAutoUpdate still present.' }
        $failed = @()
        if ($repairServices) {
            foreach ($svc in $disabled) {
                $start = if ($svc.Name -eq 'wuauserv') { 'demand' } else { 'delayed-auto' }
                & sc.exe config $svc.Name start= $start
                if ($LASTEXITCODE -ne 0) { $failed += $svc.Name }
            }
        }
        $stillDisabled = @(Get-CimInstance Win32_Service -Filter "Name='wuauserv' OR Name='UsoSvc'" | Where-Object StartMode -eq 'Disabled')
        if ($failed.Count -gt 0 -or $stillDisabled.Count -gt 0) {
            Show-State
            throw 'Beleid verwijderd, maar serviceherstel onvolledig / Policy removed, but service recovery incomplete.'
        }
        Write-Host 'NoAutoUpdate is afwezig. NoAutoUpdate is absent.'
        Write-Host 'Geen andere beleidswaarden verwijderd / No other policy values removed.'
    }
    Show-State
    Write-Host 'Sluit Instellingen, herstart Windows en controleer Windows Update.'
    Write-Host 'Close Settings, restart Windows, then check Windows Update.'
    Write-Host 'Andere GPO/MDM-instellingen kunnen de organisatiemelding behouden.'
    Write-Host 'Other GPO/MDM settings can keep the organization message visible.'
    exit 0
} catch {
    Write-Host ('FOUT / ERROR: ' + $_.Exception.Message) -ForegroundColor Red
    Write-Host 'Controleer status en back-up; wijzigingen kunnen gedeeltelijk zijn toegepast.'
    Write-Host 'Check status and backup; changes may be partially applied.'
    exit 1
}
