# Antyam — per-user Windows installer (no admin required).
# Usage:  powershell -ExecutionPolicy Bypass -File .\install.ps1 [-DesktopShortcut] [-NoPathUpdate] [-NoContextMenu]
param(
    [switch]$NoPathUpdate,
    [switch]$DesktopShortcut,
    [switch]$NoContextMenu,
    [string]$InstallDir = (Join-Path $env:LOCALAPPDATA "Programs\Antyam")
)
$ErrorActionPreference = "Stop"
$Version = "0.1.0"
$src = Join-Path $PSScriptRoot "antyam.exe"
if (-not (Test-Path -LiteralPath $src)) {
    throw "antyam.exe was not found next to install.ps1"
}

New-Item -ItemType Directory -Force -Path $InstallDir | Out-Null
Copy-Item -LiteralPath $src -Destination (Join-Path $InstallDir "antyam.exe") -Force
foreach ($doc in @("README.md", "NOTICE.md", "LICENSE")) {
    $p = Join-Path $PSScriptRoot $doc
    if (Test-Path -LiteralPath $p) { Copy-Item -LiteralPath $p -Destination (Join-Path $InstallDir $doc) -Force }
}
$exe = Join-Path $InstallDir "antyam.exe"

# Shortcuts
$ws = New-Object -ComObject WScript.Shell
function New-Shortcut([string]$dir, [string]$name) {
    New-Item -ItemType Directory -Force -Path $dir | Out-Null
    $lnk = $ws.CreateShortcut((Join-Path $dir ($name + ".lnk")))
    $lnk.TargetPath = $exe
    $lnk.WorkingDirectory = $env:USERPROFILE
    $lnk.Description = "Antyam — a fast, premium terminal"
    $lnk.IconLocation = $exe + ",0"
    $lnk.Save()
}
New-Shortcut (Join-Path $env:APPDATA "Microsoft\Windows\Start Menu\Programs") "Antyam"
if ($DesktopShortcut) {
    New-Shortcut ([Environment]::GetFolderPath("Desktop")) "Antyam"
}

# PATH (user) + broadcast environment change so new shells see `antyam`
if (-not $NoPathUpdate) {
    $cur = [Environment]::GetEnvironmentVariable("Path", "User")
    if ($null -eq $cur) { $cur = "" }
    $parts = $cur.Split(';') | Where-Object { $_ -ne "" }
    if ($parts -notcontains $InstallDir) {
        $newPath = if ($cur.Trim().Length -gt 0) { $cur.TrimEnd(';') + ";" + $InstallDir } else { $InstallDir }
        [Environment]::SetEnvironmentVariable("Path", $newPath, "User")
        try {
            Add-Type -Namespace Win32 -Name NativeMethods -MemberDefinition '[DllImport("user32.dll", SetLastError = true, CharSet = CharSet.Auto)] public static extern IntPtr SendMessageTimeout(IntPtr hWnd, uint Msg, UIntPtr wParam, string lParam, uint fuFlags, uint uTimeout, out UIntPtr lpdwResult);' -ErrorAction SilentlyContinue
            $r = [UIntPtr]::Zero
            [Win32.NativeMethods]::SendMessageTimeout([IntPtr]0xffff, 0x001A, [UIntPtr]::Zero, "Environment", 2, 2000, [ref]$r) | Out-Null
        } catch { }
    }
}

# App Paths + Add/Remove Programs (per-user)
$appPaths = "HKCU:\Software\Microsoft\Windows\CurrentVersion\App Paths\antyam.exe"
New-Item -Path $appPaths -Force | Out-Null
Set-ItemProperty -Path $appPaths -Name "(Default)" -Value $exe
Set-ItemProperty -Path $appPaths -Name "Path" -Value $InstallDir

$uninst = "HKCU:\Software\Microsoft\Windows\CurrentVersion\Uninstall\Antyam"
New-Item -Path $uninst -Force | Out-Null
Set-ItemProperty -Path $uninst -Name "DisplayName" -Value "Antyam"
Set-ItemProperty -Path $uninst -Name "DisplayVersion" -Value $Version
Set-ItemProperty -Path $uninst -Name "Publisher" -Value "Antyam contributors"
Set-ItemProperty -Path $uninst -Name "InstallLocation" -Value $InstallDir
Set-ItemProperty -Path $uninst -Name "DisplayIcon" -Value ($exe + ",0")
Set-ItemProperty -Path $uninst -Name "UninstallString" -Value "powershell.exe -NoProfile -ExecutionPolicy Bypass -File `"$InstallDir\uninstall.ps1`""
Set-ItemProperty -Path $uninst -Name "NoModify" -Value 1 -Type DWord
Set-ItemProperty -Path $uninst -Name "NoRepair" -Value 1 -Type DWord

# Explorer context menu: "Open Antyam here" for folders and folder backgrounds
if (-not $NoContextMenu) {
    foreach ($base in @("Directory", "Directory\Background")) {
        $key = "HKCU:\Software\Classes\$base\shell\Antyam"
        New-Item -Path $key -Force | Out-Null
        Set-ItemProperty -Path $key -Name "(Default)" -Value "Open Antyam here"
        Set-ItemProperty -Path $key -Name "Icon" -Value $exe
        $cmd = "$key\command"
        New-Item -Path $cmd -Force | Out-Null
        Set-ItemProperty -Path $cmd -Name "(Default)" -Value "`"$exe`" --dir `"%V`""
    }
}

Write-Host "Installed Antyam to: $InstallDir"
Write-Host "Start Menu shortcut: Antyam (Desktop: $([bool]$DesktopShortcut))"
Write-Host "Explorer: right-click a folder -> Open Antyam here"
Write-Host "Config file: $env:APPDATA\antyam\config.toml"
Write-Host "Ghostty config import: Settings > Import from Ghostty (looks in $env:APPDATA\ghostty\config and $env:LOCALAPPDATA\ghostty\config)"
Write-Host "Open a new terminal and run: antyam"
