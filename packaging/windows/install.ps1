# Ghostty Blood — per-user Windows installer (no admin required).
# Usage:  powershell -ExecutionPolicy Bypass -File .\install.ps1 [-DesktopShortcut] [-NoPathUpdate]
param(
    [switch]$NoPathUpdate,
    [switch]$DesktopShortcut,
    [string]$InstallDir = (Join-Path $env:LOCALAPPDATA "Programs\GhosttyBlood")
)
$ErrorActionPreference = "Stop"
$src = Join-Path $PSScriptRoot "ghostty.exe"
if (-not (Test-Path -LiteralPath $src)) {
    throw "ghostty.exe was not found next to install.ps1"
}

New-Item -ItemType Directory -Force -Path $InstallDir | Out-Null
Copy-Item -LiteralPath $src -Destination (Join-Path $InstallDir "ghostty.exe") -Force
foreach ($doc in @("README.md", "NOTICE.md", "LICENSE")) {
    $p = Join-Path $PSScriptRoot $doc
    if (Test-Path -LiteralPath $p) { Copy-Item -LiteralPath $p -Destination (Join-Path $InstallDir $doc) -Force }
}

$ws = New-Object -ComObject WScript.Shell
function New-Shortcut([string]$dir, [string]$name) {
    New-Item -ItemType Directory -Force -Path $dir | Out-Null
    $lnk = $ws.CreateShortcut((Join-Path $dir ($name + ".lnk")))
    $lnk.TargetPath = Join-Path $InstallDir "ghostty.exe"
    $lnk.WorkingDirectory = $env:USERPROFILE
    $lnk.Description = "Ghostty Blood — Ghostty-compatible terminal (Blood)"
    $lnk.IconLocation = (Join-Path $InstallDir "ghostty.exe") + ",0"
    $lnk.Save()
}
New-Shortcut (Join-Path $env:APPDATA "Microsoft\Windows\Start Menu\Programs") "Ghostty Blood"
if ($DesktopShortcut) {
    New-Shortcut ([Environment]::GetFolderPath("Desktop")) "Ghostty Blood"
}

if (-not $NoPathUpdate) {
    $cur = [Environment]::GetEnvironmentVariable("Path", "User")
    if ($null -eq $cur) { $cur = "" }
    $parts = $cur.Split(';') | Where-Object { $_ -ne "" }
    if ($parts -notcontains $InstallDir) {
        $newPath = if ($cur.Trim().Length -gt 0) { $cur.TrimEnd(';') + ";" + $InstallDir } else { $InstallDir }
        [Environment]::SetEnvironmentVariable("Path", $newPath, "User")
    }
}

Write-Host "Installed Ghostty Blood to: $InstallDir"
Write-Host "Start Menu shortcut: Ghostty Blood"
Write-Host "Config file: $env:APPDATA\ghostty\config.toml"
Write-Host "Ghostty config import: Settings > Import from Ghostty (looks in $env:APPDATA\ghostty\config and $env:LOCALAPPDATA\ghostty\config)"
Write-Host "Open a new terminal and run: ghostty"
