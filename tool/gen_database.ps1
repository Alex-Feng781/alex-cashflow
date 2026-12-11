# Generate drift's database.g.dart from a pure-ASCII staging path.
#
# Why: build_runner compiles its build script to AOT; on Windows a project path
# with non-ASCII characters gets mangled and the compiler cannot write
# ".dart_tool/build/entrypoint/build.dart.aot" (exit 78). Same root cause as
# the APK build, so we reuse the same workaround.
#
# Usage:
#   powershell -ExecutionPolicy Bypass -File tool\gen_database.ps1

$ErrorActionPreference = 'Continue'
$toolchain = 'H:\workbuddy\_toolchain'
$src = Split-Path -Parent $PSScriptRoot

# Fresh ASCII subfolder per run, no recursive delete (trash may be unavailable).
$stageRoot = 'H:\workbuddy\alex_cashflow_codegen'
$stage = "$stageRoot\run_$(Get-Date -Format yyyyMMdd_HHmmss)"
if ([string]::IsNullOrWhiteSpace($stage)) { throw 'staging path resolved to empty' }

$env:JAVA_HOME = "$toolchain\jdk17"
$env:PUB_HOSTED_URL = 'https://pub.flutter-io.cn'
$env:FLUTTER_STORAGE_BASE_URL = 'https://storage.flutter-io.cn'
$env:Path = "$toolchain\flutter\bin;$toolchain\flutter\bin\mingit\cmd;" +
            "$toolchain\jdk17\bin;" + $env:Path

Write-Output "source = $src"
Write-Output "stage  = $stage"

New-Item -ItemType Directory -Path $stage -Force | Out-Null

foreach ($item in @('lib', 'pubspec.yaml', 'pubspec.lock', 'analysis_options.yaml')) {
    $p = "$src\$item"
    if (Test-Path -LiteralPath $p) {
        Copy-Item -LiteralPath $p -Destination $stage -Recurse -Force
    }
}
if (-not (Test-Path -LiteralPath "$stage\pubspec.yaml")) {
    throw 'staging copy failed: pubspec.yaml missing'
}
# The staging lib includes src's existing database.g.dart. build_runner keys off
# database.dart / schema.dart and overwrites generated outputs, so no delete needed.

Set-Location -LiteralPath $stage
if ($PWD.Path -ne $stage) {
    throw "staging dir mismatch: expected $stage, got $($PWD.Path)"
}
$flutter = "$toolchain\flutter\bin\flutter.bat"
$dart = "$toolchain\flutter\bin\dart.bat"
$outFile = "$src\lib\data\database\database.g.dart"

Write-Output '=== flutter pub get ==='
& $flutter pub get 2>&1 | Select-Object -Last 3 | Out-String
if ($LASTEXITCODE -ne 0) { Write-Output "PUB_GET_FAILED=$LASTEXITCODE"; exit 1 }

Write-Output '=== build_runner build ==='
& $dart run build_runner build --delete-conflicting-outputs 2>&1 | Out-String -Width 200
$genExit = $LASTEXITCODE
Write-Output "GEN_EXIT=$genExit"
if ($genExit -ne 0) { exit $genExit }

$g = "$stage\lib\data\database\database.g.dart"
if (-not (Test-Path -LiteralPath $g)) { Write-Output 'NO_GENERATED_FILE'; exit 1 }
Copy-Item -LiteralPath $g -Destination $outFile -Force
Write-Output '=== database.g.dart delivered ==='
Get-Item -LiteralPath $outFile |
    Select-Object FullName, Length | Format-List | Out-String
