# Ghostty Blood — per-user uninstaller (removes app, shortcuts, PATH entry; keeps your config).
param(
    [string]$InstallDir = (Join-Path $env:LOCALAPPDATA "Programs\GhosttyBlood")
)
$ErrorActionPreference = "SilentlyContinue"

$lnk = Join-Path $env:APPDATA "Microsoft\Windows\Start Menu\Programs\Ghostty Blood.lnk"
Remove-Item -LiteralPath $lnk -Force
Remove-Item -LiteralPath (Join-Path ([Environment]::GetFolderPath("Desktop")) "Ghostty Blood.lnk") -Force

$cur = [Environment]::GetEnvironmentVariable("Path", "User")
if ($cur) {
    $parts = $cur.Split(';') | Where-Object { $_ -ne "" -and $_ -ne $InstallDir }
    [Environment]::SetEnvironmentVariable("Path", ($parts -join ';'), "User")
}

if (Test-Path -LiteralPath $InstallDir) { Remove-Item -LiteralPath $InstallDir -Recurse -Force }
Write-Host "Ghostty Blood uninstalled. Your config at $env:APPDATA\ghostty remains (delete it manually if you want)."
