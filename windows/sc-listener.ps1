# SoundCloud clipboard listener for Windows (PowerShell 5.1+)

$TargetDir = Join-Path $env:USERPROFILE "Downloads"
$LogFile   = Join-Path $TargetDir "sc_listener.log"

function Write-Log([string]$Message) {
    $stamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
    Add-Content -Path $LogFile -Value "[$stamp] $Message" -Encoding UTF8
}

if (-not (Test-Path $LogFile)) { New-Item -ItemType File -Path $LogFile -Force | Out-Null }
Write-Log "=== SoundCloud Listener Process Started ==="

$LastClip = ""

while ($true) {
    $clip = Get-Clipboard -Raw
    if ($clip) { $clip = $clip.Trim() }

    if ($clip -and $clip -ne $LastClip) {
        $LastClip = $clip

        if ($clip -match 'soundcloud\.com') {
            Write-Log "MATCH: SoundCloud URL copied -> $clip"
            Write-Log "STATUS: Launching scdl..."

            Push-Location $TargetDir
            & scdl --original-art -l $clip 2>&1 | ForEach-Object { Write-Log $_.ToString() }
            $exit = $LASTEXITCODE
            Pop-Location

            if ($exit -eq 0) {
                Write-Log "SUCCESS: Track downloaded successfully."
            } else {
                Write-Log "ERROR: scdl encountered an error. Check details above."
            }

            # Clear clipboard to avoid downloading the same link twice
            Set-Clipboard -Value " "
            $LastClip = ""
        } else {
            $short = if ($clip.Length -gt 60) { $clip.Substring(0, 60) } else { $clip }
            Write-Log "IGNORE: Non-SoundCloud content copied -> `"$short...`""
        }
    }
    Start-Sleep -Seconds 1
}
