# Makes the file to upload to Google Play: releases/Postmark-<version>/Postmark-<version>.aab
# Run it from the project folder:  powershell -ExecutionPolicy Bypass -File tool/release.ps1
# The steps around it are in docs/RELEASING.md.

$ErrorActionPreference = 'Stop'

function Stop-Release([string]$Message) {
    Write-Host ''
    Write-Host "STOPPED: $Message" -ForegroundColor Red
    exit 1
}

# key=value lines, as Gradle reads them.
function Read-Properties([string]$Path) {
    $found = @{}
    foreach ($line in Get-Content -LiteralPath $Path -Encoding UTF8) {
        if ($line -match '^\s*([^#!=\s]+)\s*=\s*(.*?)\s*$') { $found[$Matches[1]] = $Matches[2] -replace '\\(.)', '$1' }
    }
    $found
}

# The SHA-256 fingerprints keytool prints.
function Get-Fingerprints([string[]]$Lines) {
    @($Lines | Select-String -Pattern 'SHA-?256:\s*((?:[0-9A-F]{2}:){31}[0-9A-F]{2})' | ForEach-Object { $_.Matches[0].Groups[1].Value })
}

$project = Split-Path -Parent $PSScriptRoot
Set-Location -LiteralPath $project

# On some computers Java cannot use the usual temp folder, and Gradle stops with
# "Unable to establish loopback connection". A folder in build/ always works.
if (-not $env:JAVA_TOOL_OPTIONS) {
    $sockets = Join-Path $project 'build/java'
    New-Item -ItemType Directory -Force -Path $sockets | Out-Null
    $env:JAVA_TOOL_OPTIONS = '"-Djdk.net.unixdomain.tmpdir=' + $sockets.Replace('\', '/') + '"'
}

# The version comes from pubspec.yaml and nowhere else.
$line = Select-String -LiteralPath 'pubspec.yaml' -Pattern '^version:\s*(\d+\.\d+\.\d+\+\d+)\s*$'
if (-not $line) { Stop-Release 'pubspec.yaml has no line like "version: 1.0.0+1".' }
$version = $line.Matches[0].Groups[1].Value

$flutter = (Get-Command flutter -ErrorAction SilentlyContinue).Source
if (-not $flutter -and (Test-Path 'android/local.properties')) {
    $sdk = (Read-Properties 'android/local.properties')['flutter.sdk']
    if ($sdk) { $flutter = Join-Path $sdk 'bin/flutter.bat' }
}
if (-not $flutter -or -not (Test-Path -LiteralPath $flutter)) { Stop-Release 'Flutter was not found. Add its bin folder to PATH.' }

$keytool = @(
    (Get-Command keytool -ErrorAction SilentlyContinue).Source
    if ($env:JAVA_HOME) { Join-Path $env:JAVA_HOME 'bin/keytool.exe' }
    Join-Path $env:ProgramFiles 'Android/Android Studio/jbr/bin/keytool.exe'
) | Where-Object { $_ -and (Test-Path -LiteralPath $_) } | Select-Object -First 1
if (-not $keytool) { Stop-Release 'keytool was not found. It comes with Android Studio.' }

# The upload key, from a file that is never committed.
$uploadKey = $null
if (Test-Path 'android/key.properties') {
    $key = Read-Properties 'android/key.properties'
    foreach ($name in 'storeFile', 'storePassword', 'keyAlias', 'keyPassword') {
        if (-not $key[$name]) { Stop-Release "android/key.properties has no $name." }
    }
    # Gradle reads a relative storeFile from android/app.
    $store = $key['storeFile']
    if (-not [IO.Path]::IsPathRooted($store)) { $store = Join-Path $project "android/app/$store" }
    if (-not (Test-Path -LiteralPath $store)) { Stop-Release "The key file in android/key.properties does not exist: $store" }
    # The password goes through the environment, so it is in no command line.
    $env:POSTMARK_STORE_PASSWORD = $key['storePassword']
    try {
        $ErrorActionPreference = 'Continue'
        $printed = & $keytool '-J-Duser.language=en' -list -v -keystore $store -alias $key['keyAlias'] '-storepass:env' POSTMARK_STORE_PASSWORD 2>$null
        $opened = $LASTEXITCODE -eq 0
    } finally {
        $ErrorActionPreference = 'Stop'
        Remove-Item Env:POSTMARK_STORE_PASSWORD
    }
    if (-not $opened) { Stop-Release 'The upload key could not be opened. Check the password and the alias in android/key.properties.' }
    $uploadKey = @(Get-Fingerprints $printed)[0]
}

$name = "Postmark-$version"
$folderName = if ($uploadKey) { $name } else { "$name-unsigned" }
$folder = Join-Path $project "releases/$folderName"
if (Test-Path -LiteralPath $folder) {
    Stop-Release "releases/$folderName exists already, and is never overwritten. For a new release, raise both the version name and the build number in pubspec.yaml, for example 1.0.0+1 to 1.0.1+2."
}

# Not Stop while Flutter runs: PowerShell takes any warning it prints for an error.
$ErrorActionPreference = 'Continue'
foreach ($step in @(
        @('Checking the code', 'The code check failed', 'analyze'),
        @('Running the tests', 'The tests failed', 'test'),
        @("Building $version", 'The build failed', 'build', 'appbundle', '--release'))) {
    Write-Host ''
    Write-Host "== $($step[0])" -ForegroundColor Cyan
    $arguments = $step[2..($step.Count - 1)]
    & $flutter @arguments
    if ($LASTEXITCODE -ne 0) { Stop-Release "$($step[1]). No release was made." }
}

# Who really signed it: read from the finished file.
$bundle = Join-Path $project 'build/app/outputs/bundle/release/app-release.aab'
if (-not (Test-Path -LiteralPath $bundle)) { Stop-Release 'The build made no bundle.' }
$signers = @(Get-Fingerprints (& $keytool '-J-Duser.language=en' -printcert -jarfile $bundle 2>$null))
$ErrorActionPreference = 'Stop'
if ($uploadKey -and $signers -notcontains $uploadKey) { Stop-Release 'The bundle is not signed with the upload key. No release was made.' }

$file = Join-Path $folder "$name.aab"
try {
    New-Item -ItemType Directory -Path $folder | Out-Null
    Copy-Item -LiteralPath $bundle -Destination $file
} catch {
    if (Test-Path -LiteralPath $folder) { Remove-Item -LiteralPath $folder -Recurse }
    Stop-Release "The bundle could not be copied: $($_.Exception.Message)"
}

Write-Host ''
Write-Host "File:     $file" -ForegroundColor Green
Write-Host "Version:  $version"
if ($uploadKey) {
    Write-Host 'Signed:   yes, with the upload key'
} else {
    Write-Host 'Signed:   NO. Google Play will not accept this file.' -ForegroundColor Yellow
    Write-Host '          Set up the upload key first: docs/RELEASING.md, step 1.'
}
