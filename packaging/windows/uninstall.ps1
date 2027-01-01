# Antyam — per-user uninstaller (removes app, shortcuts, PATH entry, context menu; keeps your config).
param(
    [string]$InstallDir = (Join-Path $env:LOCALAPPDATA "Programs\Antyam")
)
$ErrorActionPreference = "SilentlyContinue"

$lnk = Join-Path $env:APPDATA "Microsoft\Windows\Start Menu\Programs\Antyam.lnk"
Remove-Item -LiteralPath $lnk -Force
Remove-Item -LiteralPath (Join-Path ([Environment]::GetFolderPath("Desktop")) "Antyam.lnk") -Force

$cur = [Environment]::GetEnvironmentVariable("Path", "User")
if ($cur) {
    $parts = $cur.Split(';') | Where-Object { $_ -ne "" -and $_ -ne $InstallDir }
    [Environment]::SetEnvironmentVariable("Path", ($parts -join ';'), "User")
}

foreach ($base in @("Directory", "Directory\Background")) {
    Remove-Item -Path "HKCU:\Software\Classes\$base\shell\Antyam" -Recurse -Force
}
Remove-Item -Path "HKCU:\Software\Microsoft\Windows\CurrentVersion\App Paths\antyam.exe" -Recurse -Force
Remove-Item -Path "HKCU:\Software\Microsoft\Windows\CurrentVersion\Uninstall\Antyam" -Recurse -Force
Remove-Item -Path "HKCU:\Software\Classes\Applications\antyam.exe" -Recurse -Force

if (Test-Path -LiteralPath $InstallDir) { Remove-Item -LiteralPath $InstallDir -Recurse -Force }
Write-Host "Antyam uninstalled. Your config at $env:APPDATA\antyam remains (delete it manually if you want)."
