# Claude Code Power Pack - Windows Installer
# Usage: irm https://raw.githubusercontent.com/YOUR_USERNAME/claude-code-power-pack/main/install.ps1 | iex

$ErrorActionPreference = "Stop"

$installDir = Join-Path $env:USERPROFILE ".claude\commands\pp"
$sourceDir = Join-Path $PSScriptRoot "commands\pp"

Write-Host ""
Write-Host "Claude Code Power Pack - Installer" -ForegroundColor Cyan
Write-Host "====================================" -ForegroundColor Cyan
Write-Host ""

# Check if running from repo or remote
if (-not (Test-Path $sourceDir)) {
    Write-Host "Downloading from GitHub..." -ForegroundColor Yellow
    $tempDir = Join-Path $env:TEMP "cc-power-pack"
    if (Test-Path $tempDir) { Remove-Item $tempDir -Recurse -Force }
    New-Item -ItemType Directory -Path $tempDir | Out-Null

    $zipUrl = "https://github.com/JunCola1017/claude-code-power-pack/archive/main.zip"
    $zipPath = Join-Path $tempDir "pack.zip"
    Invoke-WebRequest -Uri $zipUrl -OutFile $zipPath
    Expand-Archive -Path $zipPath -DestinationPath $tempDir
    $sourceDir = Join-Path $tempDir "claude-code-power-pack-main\commands\pp"
}

# Create install directory
if (-not (Test-Path $installDir)) {
    New-Item -ItemType Directory -Path $installDir -Force | Out-Null
    Write-Host "Created: $installDir" -ForegroundColor Green
}

# Copy commands
$commands = Get-ChildItem -Path $sourceDir -Filter "*.md"
$count = 0
foreach ($cmd in $commands) {
    $dest = Join-Path $installDir $cmd.Name
    Copy-Item -Path $cmd.FullName -Destination $dest -Force
    $name = $cmd.BaseName
    Write-Host "  Installed /pp:$name" -ForegroundColor Green
    $count++
}

Write-Host ""
Write-Host "$count commands installed successfully!" -ForegroundColor Cyan
Write-Host ""
Write-Host "Try it now — open Claude Code and type:" -ForegroundColor White
Write-Host "  /pp:review path/to/your/file.py" -ForegroundColor Yellow
Write-Host "  /pp:test path/to/your/file.py" -ForegroundColor Yellow
Write-Host "  /pp:pr" -ForegroundColor Yellow
Write-Host ""
