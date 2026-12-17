# Adds sc-start, sc-stop and sc-log to PowerShell.
# Load it from your profile: . "$HOME\sc-listener\windows\sc-commands.ps1"

$script:ScScript = Join-Path $PSScriptRoot "sc-listener.ps1"
$script:ScLog    = Join-Path $env:USERPROFILE "Downloads\sc_listener.log"

function Get-ScListenerProcess {
    Get-CimInstance Win32_Process -Filter "Name = 'powershell.exe'" |
        Where-Object { $_.CommandLine -like "*sc-listener.ps1*" }
}

function sc-start {
    if (Get-ScListenerProcess) {
        Write-Host "SoundCloud listener is already running."
        return
    }
    Start-Process powershell -WindowStyle Hidden -ArgumentList @(
        "-NoProfile", "-ExecutionPolicy", "Bypass", "-File", "`"$script:ScScript`""
    )
    Write-Host "SoundCloud listener turned ON. Logging to $script:ScLog"
}

function sc-stop {
    $procs = Get-ScListenerProcess
    if ($procs) {
        $procs | ForEach-Object { Stop-Process -Id $_.ProcessId -Force }
        Write-Host "SoundCloud listener turned OFF."
    } else {
        Write-Host "SoundCloud listener is not running."
    }
}

function sc-log {
    Get-Content -Path $script:ScLog -Tail 20 -Wait
}
