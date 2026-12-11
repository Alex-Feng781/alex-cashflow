# Build helper: produce a Flutter release APK from an ASCII staging path.
#
# Why: the project directory name contains non-ASCII characters. On Windows,
# AGP 9.x refuses to apply its plugin, and the Dart AOT snapshotter cannot read
# app.dill from such a path. Building from a pure-ASCII staging directory works.
#
# The source root is inferred from this script's location (tool/), so this file
# itself stays pure ASCII and is safe for Windows PowerShell 5.1.
#
# Usage:
#   powershell -ExecutionPolicy Bypass -File tool\build_apk.ps1
#   powershell -ExecutionPolicy Bypass -File tool\build_apk.ps1 -Abi android-arm

param(
    [string]$Abi = 'android-arm64',
    # Public build for other people: strips the real bill CSVs from assets/seed
    # so the shipped APK contains no merchant names, amounts or order numbers.
    # The app then starts with an empty ledger (loadSeedAsset treats missing
    # assets as "no seed data", not as an error).
    [switch]$Public
)

$ErrorActionPreference = 'Continue'
$toolchain = 'H:\workbuddy\_toolchain'
$src = Split-Path -Parent $PSScriptRoot

# Each run uses a brand-new ASCII subfolder and never recursively deletes it.
# Some environments refuse Remove-Item -Recurse (trash unavailable), which used
# to abort the whole build at step one. A fresh folder also guarantees no stale
# incremental artifacts are reused.
$stageRoot = 'H:\workbuddy\alex_cashflow_build'
$stage = "$stageRoot\run_$(Get-Date -Format yyyyMMdd_HHmmss)"
if ([string]::IsNullOrWhiteSpace($stage)) { throw 'staging path resolved to empty' }

# String interpolation instead of Join-Path: on this box Join-Path has returned
# $null for some parameter shapes, which silently made Copy-Item target the
# current (non-ASCII) directory and Gradle then failed.
$env:JAVA_HOME = "$toolchain\jdk17"
$env:ANDROID_HOME = "$toolchain\android-sdk"
$env:ANDROID_SDK_ROOT = $env:ANDROID_HOME
$env:PUB_HOSTED_URL = 'https://pub.flutter-io.cn'
$env:FLUTTER_STORAGE_BASE_URL = 'https://storage.flutter-io.cn'
$env:Path = "$toolchain\flutter\bin;$toolchain\flutter\bin\mingit\cmd;" +
            "$toolchain\jdk17\bin;$toolchain\android-sdk\platform-tools;" + $env:Path

Write-Output "source = $src"
Write-Output "stage  = $stage"
Write-Output "abi    = $Abi"

New-Item -ItemType Directory -Path $stage -Force | Out-Null

foreach ($item in @('lib','android','assets','pubspec.yaml','pubspec.lock','analysis_options.yaml')) {
    $p = "$src\$item"
    if (Test-Path -LiteralPath $p) {
        Copy-Item -LiteralPath $p -Destination $stage -Recurse -Force
    }
}
if (-not (Test-Path -LiteralPath "$stage\pubspec.yaml")) {
    throw 'staging copy failed: pubspec.yaml missing'
}

# NOTE: only the STAGING copy is touched here; the source tree keeps its CSVs.
if ($Public) {
    $seedDir = "$stage\assets\seed"
    if (Test-Path -LiteralPath $seedDir) {
        Get-ChildItem -LiteralPath $seedDir -Filter '*.csv' -File -ErrorAction SilentlyContinue |
            ForEach-Object { Remove-Item -LiteralPath $_.FullName -Force }
        # Keep the directory non-empty so the asset-dir declaration still resolves.
        $keep = "$seedDir\.gitkeep"
        if (-not (Test-Path -LiteralPath $keep)) {
            [System.IO.File]::WriteAllText($keep, '')
        }
        Write-Output '=== public build: real bill assets removed from staging ==='
    } else {
        Write-Output '=== public build: no assets/seed in source (nothing to strip) ==='
    }
} else {
    # Personal build. Two things stay as they always were:
    #   1. the real bill assets are kept, so the phone gets its own data back;
    #   2. key.properties is dropped, so the APK is signed with the debug key
    #      again -- that is the key already on the phone, so `adb install -r`
    #      upgrades in place. Signing it with the new release key would make the
    #      phone refuse the update (signature mismatch) and lose the ledger.
    $kp = "$stage\android\key.properties"
    if (Test-Path -LiteralPath $kp) { Remove-Item -LiteralPath $kp -Force }
    Write-Output '=== PERSONAL build: contains real bills, debug-signed -- DO NOT SHARE ==='
}

Set-Location -LiteralPath $stage
if ($PWD.Path -ne $stage) {
    throw "staging dir mismatch: expected $stage, got $($PWD.Path)"
}
$flutter = "$toolchain\flutter\bin\flutter.bat"

Write-Output '=== flutter pub get ==='
& $flutter pub get 2>&1 | Select-Object -Last 3 | Out-String
if ($LASTEXITCODE -ne 0) { Write-Output "PUB_GET_FAILED=$LASTEXITCODE"; exit 1 }

# sqlite3 3.9.x native-asset hook downloads libsqlite3.so from GitHub Releases.
# This machine only reaches the internet through a proxy, so the Dart hook
# download fails with "Connection closed before full header was received".
# Workaround: seed the .so back into the hook's shared build cache. The hook
# verifies sha256 first and, on a hit, skips the network entirely. The cache
# dir is named download-<sha256-prefix>, and we copy it into the SAME relative
# path inside the fresh stage's own .dart_tool tree.
$cacheRoot = Join-Path $stageRoot '.dart_tool\hooks_runner\shared\sqlite3\build'
if ($null -ne $cacheRoot -and (Test-Path -LiteralPath $cacheRoot)) {
    $seedCount = 0
    Get-ChildItem -Path "$cacheRoot\*\libsqlite3.so" -ErrorAction SilentlyContinue |
        ForEach-Object {
            $relDir = $_.Directory.Name
            $dstDir = "$stage\.dart_tool\hooks_runner\shared\sqlite3\build\$relDir"
            New-Item -ItemType Directory -Path $dstDir -Force | Out-Null
            Copy-Item -LiteralPath $_.FullName -Destination "$dstDir\libsqlite3.so" -Force
            $seedCount++
        }
    if ($seedCount -gt 0) {
        Write-Output "=== sqlite3 native asset: reused $seedCount cached binary(ies) ==="
    }
}

Write-Output "=== flutter build apk --release --target-platform $Abi ==="
$buildArgs = @('build','apk','--release','--target-platform',$Abi)
if ($Public) {
    # Drops the zero-base start date: other people's ledgers are empty, a start
    # date would only silently swallow back-dated entries.
    $buildArgs += '--dart-define=PUBLIC_BUILD=true'
}
& $flutter @buildArgs 2>&1 | Out-String -Width 200
$buildExit = $LASTEXITCODE
Write-Output "BUILD_EXIT=$buildExit"
if ($buildExit -ne 0) { exit $buildExit }

$apk = "$stage\build\app\outputs\flutter-apk\app-release.apk"
if (-not (Test-Path -LiteralPath $apk)) { Write-Output 'NO_APK_PRODUCED'; exit 1 }

$dest = "$src\build\app\outputs\flutter-apk"
New-Item -ItemType Directory -Path $dest -Force | Out-Null
Copy-Item -LiteralPath $apk -Destination $dest -Force
Write-Output '=== APK delivered ==='
Get-Item -LiteralPath "$dest\app-release.apk" |
    Select-Object FullName, Length, LastWriteTime | Format-List | Out-String
Write-Output "staging kept at $stage (old run_* folders can be removed manually)"
