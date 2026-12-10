$ErrorActionPreference = 'Stop'

$packageRoot = Split-Path -Path $PSScriptRoot -Parent
$launcherPath = Join-Path -Path $PSScriptRoot -ChildPath 'Start-AVR-Miner.bat'
$shortcutPath = Join-Path -Path $packageRoot -ChildPath 'Start AVR Miner.lnk'

$shell = New-Object -ComObject WScript.Shell
$shortcut = $shell.CreateShortcut($shortcutPath)
$shortcut.TargetPath = $launcherPath
$shortcut.WorkingDirectory = $packageRoot
$shortcut.Description = 'Start Duino-Coin AVR Miner'
$shortcut.IconLocation = Join-Path -Path $env:SystemRoot -ChildPath 'System32\cmd.exe,0'
$shortcut.Save()

Write-Host "Created shortcut: $shortcutPath" -ForegroundColor Green
