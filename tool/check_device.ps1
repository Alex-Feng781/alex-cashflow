<#
.SYNOPSIS
  Verify the ADB connection to the Huawei / HarmonyOS phone, read the AOSP
  compatibility-layer API level, and check it against the built APK.

.EXAMPLE
  powershell -ExecutionPolicy Bypass -File tool\check_device.ps1
  powershell -ExecutionPolicy Bypass -File tool\check_device.ps1 -Install

.NOTES
  Output is intentionally ASCII-only: Windows PowerShell 5.1 reads .ps1 files
  as ANSI unless a BOM is present, so Chinese literals would be garbled.
#>
param([switch]$Install)

$ErrorActionPreference = 'Continue'
$tc   = 'H:\workbuddy\_toolchain'
$adb  = Join-Path $tc 'android-sdk\platform-tools\adb.exe'
$aapt = Join-Path $tc 'android-sdk\build-tools\35.0.0\aapt2.exe'
$root = Split-Path -Parent $PSScriptRoot
$apk  = Join-Path $root 'build\app\outputs\flutter-apk\app-release.apk'

if (-not (Test-Path $adb)) { Write-Output "ERROR: adb not found: $adb"; exit 2 }

function Get-Prop([string]$name) {
    $v = (& $adb shell getprop $name 2>&1 | Out-String).Trim()
    if ([string]::IsNullOrWhiteSpace($v) -or $v -match '^getprop:') { return '' }
    return $v
}

Write-Output '=== 1. ADB devices ==='
$raw = & $adb devices 2>&1 | ForEach-Object { "$_".Trim() }
$raw | Where-Object { $_ -ne '' } | ForEach-Object { Write-Output ($_ -replace '\s+', '  ') }
$devs = @($raw | Where-Object { $_ -match '\s+(device|unauthorized|offline|recovery|sideload)$' })

if ($devs.Count -eq 0) {
    Write-Output ' '
    Write-Output 'RESULT: NO DEVICE. Check in this order:'
    Write-Output '  1) Use the original USB cable (many cables are charge-only).'
    Write-Output '  2) On the phone: Settings > About > tap "HarmonyOS version" 7 times.'
    Write-Output '  3) Settings > System & updates > Developer options > USB debugging = ON.'
    Write-Output '     On HarmonyOS 4.x also turn ON "Allow ADB debugging in charge only mode".'
    Write-Output '  4) Pull down the notification shade > USB used for > Transfer files (MTP).'
    Write-Output '  5) Accept the "Allow USB debugging?" popup, tick "Always allow".'
    Write-Output '  6) If still empty: adb kill-server / adb start-server, replug, or install'
    Write-Output '     the Huawei USB driver / HiSuite; revoke USB debugging authorizations.'
    exit 1
}
if ($devs[0] -match 'unauthorized') {
    Write-Output 'RESULT: UNAUTHORIZED - unlock the phone and accept the RSA popup (tick Always allow).'
    exit 1
}
if ($devs[0] -match 'offline') {
    Write-Output 'RESULT: OFFLINE - replug the cable, unlock the screen, then adb kill-server / start-server.'
    exit 1
}
if ($devs.Count -gt 1) {
    Write-Output "WARNING: $($devs.Count) devices attached; only the first one is inspected."
}
$serial = ($devs[0] -split '\s+')[0]
Write-Output "RESULT: device $serial authorized (state = device)"

Write-Output ' '
Write-Output '=== 2. Device properties ==='
$sdk      = Get-Prop 'ro.build.version.sdk'
$release  = Get-Prop 'ro.build.version.release'
$hmos     = Get-Prop 'hw_sc.build.platform.version'
$emui     = Get-Prop 'ro.build.version.emui'
$model    = Get-Prop 'ro.product.model'
$mkt      = Get-Prop 'ro.config.marketing_name'
$abi      = Get-Prop 'ro.product.cpu.abi'
$abilist  = Get-Prop 'ro.product.cpu.abilist'
$display  = Get-Prop 'ro.build.display.id'
Write-Output ("  {0,-24} {1}" -f 'market name       :', $(if ($mkt) { $mkt } else { $model }))
Write-Output ("  {0,-24} {1}" -f 'model             :', $model)
Write-Output ("  {0,-24} {1}" -f 'HarmonyOS         :', $hmos)
Write-Output ("  {0,-24} {1}" -f 'EMUI              :', $emui)
Write-Output ("  {0,-24} {1}" -f 'build display     :', $display)
Write-Output ("  {0,-24} {1}" -f 'AOSP API level    :', "$sdk (Android $release)")
Write-Output ("  {0,-24} {1}" -f 'primary ABI       :', $abi)
Write-Output ("  {0,-24} {1}" -f 'supported ABIs    :', $abilist)

Write-Output ' '
Write-Output '=== 3. APK declaration ==='
$apkMin = $null; $apkTarget = $null; $apkCompile = $null; $apkAbis = ''
if (-not (Test-Path $apk)) {
    Write-Output "  APK NOT FOUND: $apk  (run tool/build_apk.ps1 first)"
} elseif (-not (Test-Path $aapt)) {
    Write-Output "  aapt2 NOT FOUND: $aapt"
} else {
    $badging = (& $aapt dump badging $apk 2>&1 | Out-String) -split "`n"
    foreach ($line in $badging) {
        if ($line -match "minSdkVersion:'(\d+)'")                 { $apkMin = [int]$Matches[1] }
        if ($line -match "targetSdkVersion:'(\d+)'")              { $apkTarget = [int]$Matches[1] }
        if ($line -match "compileSdkVersion='(\d+)'")             { $apkCompile = [int]$Matches[1] }
        if ($line -match "^native-code:(.*)$")                    { $apkAbis = $Matches[1].Trim() }
    }
    Write-Output ("  {0,-24} {1}" -f 'file              :', $apk)
    Write-Output ("  {0,-24} {1}" -f 'size              :', ('{0:N2} MB' -f ((Get-Item $apk).Length / 1MB)))
    Write-Output ("  {0,-24} {1}" -f 'minSdkVersion     :', $apkMin)
    Write-Output ("  {0,-24} {1}" -f 'targetSdkVersion  :', $apkTarget)
    Write-Output ("  {0,-24} {1}" -f 'compileSdkVersion :', $apkCompile)
    Write-Output ("  {0,-24} {1}" -f 'native-code       :', $apkAbis)
    Write-Output '  NOTE: only arm64-v8a contains libapp.so/libflutter.so; the other ABIs'
    Write-Output '        are sqlite3/dartjni helper libs bundled unconditionally.'
}

Write-Output ' '
Write-Output '=== 4. Verdict ==='
if ($sdk -and $apkMin) {
    if ([int]$sdk -ge $apkMin) {
        Write-Output "  COMPATIBLE: device API $sdk >= APK minSdk $apkMin."
    } else {
        Write-Output "  NOT COMPATIBLE: device API $sdk < APK minSdk $apkMin -> lower minSdkVersion."
    }
    Write-Output "  targetSdk $apkTarget is intentionally NOT lowered to the device API:"
    Write-Output '  it declares the behaviour level, and the OS handles older devices.'
}
if ($abi -and $apkAbis -match [regex]::Escape($abi)) {
    Write-Output "  ABI MATCH: $abi is present in the APK."
} elseif ($apkAbis) {
    Write-Output "  ABI WARNING: primary ABI $abi not listed -> rebuild for this ABI."
}
    Write-Output '  DECISION (2026-11-09): keep Flutter defaults:'
    Write-Output '    minSdk=24 / targetSdk=36 / compileSdk=36. No gradle change needed.'
    Write-Output '    Re-run this script after any Flutter or Android SDK upgrade.'

if ($Install) {
    Write-Output ' '
    Write-Output '=== 5. Install APK on device ==='
    if (-not (Test-Path $apk)) { Write-Output '  ERROR: APK not found.'; exit 2 }
    # adb.exe may mis-handle the Chinese project path on Windows; stage it in ASCII first.
    $stage = Join-Path $env:TEMP 'alex_cashflow-release.apk'
    Copy-Item $apk $stage -Force
    & $adb install -r $stage 2>&1 | ForEach-Object { Write-Output "  $_" }
    Write-Output "  INSTALL_EXIT=$LASTEXITCODE"
    Remove-Item $stage -Force -ErrorAction SilentlyContinue
    if ($LASTEXITCODE -eq 0) {
        Write-Output '  Installed. Launch "alex_cashflow" from the app drawer.'
    }
} else {
    Write-Output ' '
    Write-Output '  To also install the APK, re-run with -Install'
    Write-Output '  (powershell -ExecutionPolicy Bypass -File tool\check_device.ps1 -Install)'
}
