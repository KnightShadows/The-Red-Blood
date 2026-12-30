#Requires -Version 5.1
# One-line installer for itrb (Igris The Red Blood) on Windows x86-64:
#   irm https://raw.githubusercontent.com/KnightShadows/The-Red-Blood/main/install.ps1 | iex

param(
    [string]$Version = "latest",
    [string]$Repo = "KnightShadows/The-Red-Blood",
    [string]$InstallDir = "$env:USERPROFILE\.itrb\bin"
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12

Write-Host "Installing itrb (Igris The Red Blood)..." -ForegroundColor Red

if ($Version -eq "latest") {
    $release = Invoke-RestMethod -Uri "https://api.github.com/repos/$Repo/releases/latest" -Headers @{ "User-Agent" = "itrb-installer" }
    $tag = $release.tag_name
} else {
    $tag = if ($Version.StartsWith("v")) { $Version } else { "v$Version" }
}

if ([string]::IsNullOrWhiteSpace($tag)) {
    throw "Could not determine release tag for $Repo."
}

$archiveName = "itrb-$tag-windows-x86_64.zip"
$baseUrl = "https://github.com/$Repo/releases/download/$tag"
$tmpDir = Join-Path ([System.IO.Path]::GetTempPath()) ("itrb-install-" + [Guid]::NewGuid().ToString("N"))
New-Item -ItemType Directory -Force -Path $tmpDir | Out-Null

try {
    $zipPath = Join-Path $tmpDir $archiveName
    $sumsPath = Join-Path $tmpDir "SHA256SUMS.txt"

    Write-Host "Downloading $archiveName ($tag)..."
    Invoke-WebRequest -Uri "$baseUrl/$archiveName" -OutFile $zipPath -UseBasicParsing
    Invoke-WebRequest -Uri "$baseUrl/SHA256SUMS.txt" -OutFile $sumsPath -UseBasicParsing

    # Fail-closed SHA-256 verification before extracting
    $expectedLine = Get-Content $sumsPath | Where-Object { $_ -match [regex]::Escape($archiveName) } | Select-Object -First 1
    if (-not $expectedLine) {
        throw "SHA256SUMS.txt does not contain an entry for $archiveName."
    }
    $expectedHash = ($expectedLine.Trim() -split '\s+')[0].ToLowerInvariant()
    $actualHash = (Get-FileHash -Path $zipPath -Algorithm SHA256).Hash.ToLowerInvariant()
    if ($expectedHash -ne $actualHash) {
        throw "SHA-256 mismatch for $archiveName! Expected $expectedHash, got $actualHash."
    }
    Write-Host "Verified SHA-256: $actualHash" -ForegroundColor Green

    $extractDir = Join-Path $tmpDir "extract"
    Expand-Archive -Path $zipPath -DestinationPath $extractDir -Force

    New-Item -ItemType Directory -Force -Path $InstallDir | Out-Null
    Copy-Item -Path (Join-Path $extractDir "itrb.exe") -Destination (Join-Path $InstallDir "itrb.exe") -Force

    # Add InstallDir to User PATH if not already present
    $userPath = [Environment]::GetEnvironmentVariable("Path", "User")
    if ($null -eq $userPath) { $userPath = "" }
    $entries = $userPath -split ';' | Where-Object { -not [string]::IsNullOrWhiteSpace($_) }
    $already = $entries | Where-Object { $_.TrimEnd('\').Equals($InstallDir.TrimEnd('\'), [StringComparison]::OrdinalIgnoreCase) }
    if (-not $already) {
        $newPath = if ($entries.Count -gt 0) { ($entries + $InstallDir) -join ';' } else { $InstallDir }
        [Environment]::SetEnvironmentVariable("Path", $newPath, "User")
        $env:Path = "$InstallDir;$env:Path"
        Write-Host "Added $InstallDir to User PATH." -ForegroundColor Green
    } else {
        Write-Host "$InstallDir is already on User PATH."
    }

    & (Join-Path $InstallDir "itrb.exe") version
    Write-Host "Installed! Open a new terminal and run: itrb doctor" -ForegroundColor Green
} finally {
    Remove-Item -Path $tmpDir -Recurse -Force -ErrorAction SilentlyContinue
}
