[CmdletBinding()]
param(
    [string]$OutputDirectory = (Join-Path $PSScriptRoot "../../device-audit")
)

$ErrorActionPreference = "Stop"

if (-not (Get-Command adb -ErrorAction SilentlyContinue)) {
    throw "ADB not found. Install Android SDK Platform-Tools and add adb.exe to PATH."
}

$null = New-Item -ItemType Directory -Force -Path $OutputDirectory
$reportPath = Join-Path $OutputDirectory "device-report.txt"
$lines = [System.Collections.Generic.List[string]]::new()
$lines.Add("AmberOS read-only device audit")
$lines.Add(("Collected: {0:yyyy-MM-dd HH:mm:ss zzz}" -f (Get-Date)))
$lines.Add("The report excludes ADB serials, IMEI, product IDs, modem calibration and account identifiers.")
$lines.Add("")

# adb devices displays serials on screen; only count authorized devices here.
# Never write the raw adb devices output into the report.
$devices = (& adb devices) 2>&1
$ready = @($devices | Select-String "\sdevice$")
if ($ready.Count -ne 1) {
    $unauthorized = @($devices | Select-String "\sunauthorized$").Count
    $offline = @($devices | Select-String "\soffline$").Count
    $lines.Add(("Authorized device count: {0}" -f $ready.Count))
    $lines.Add(("Unauthorized device count: {0}" -f $unauthorized))
    $lines.Add(("Offline device count: {0}" -f $offline))
    $lines.Add("Expected exactly one authorized device. Check USB debugging and accept the RSA prompt.")
    $lines | Set-Content -Encoding UTF8 $reportPath
    throw "Expected exactly one authorized ADB device. Report saved to $reportPath"
}

$properties = @(
    "ro.product.model",
    "ro.product.device",
    "ro.product.name",
    "ro.build.display.id",
    "ro.build.version.release",
    "ro.build.version.sdk",
    "ro.product.cpu.abi",
    "ro.product.cpu.abilist",
    "ro.board.platform",
    "ro.hardware",
    "ro.boot.hardware",
    "ro.treble.enabled",
    "ro.vndk.version"
)

$lines.Add("[Selected build properties]")
foreach ($property in $properties) {
    $value = (& adb shell getprop $property 2>$null | Out-String).Trim()
    $lines.Add(("{0}={1}" -f $property, $value))
}

$lines.Add("")
$lines.Add("[Memory summary]")
$mem = & adb shell cat /proc/meminfo 2>$null
$mem | Select-Object -First 8 | ForEach-Object { $lines.Add($_.ToString()) }

$lines.Add("")
$lines.Add("[Filesystem capacity]")
$df = & adb shell df -h /data /system /vendor 2>$null
$df | ForEach-Object { $lines.Add($_.ToString()) }

$lines.Add("")
$lines.Add("[Visible by-name partition names; access may be restricted]")
$parts = & adb shell ls /dev/block/platform/bootdevice/by-name 2>$null
if ($LASTEXITCODE -eq 0) {
    $parts | ForEach-Object { $lines.Add($_.ToString()) }
} else {
    $lines.Add("Not readable without elevated access; no root access was requested.")
}

$lines | Set-Content -Encoding UTF8 $reportPath
Write-Host "Read-only audit saved to: $reportPath"
Write-Host "Review the report locally before sharing it. Do not share personal identifiers or full device dumps."
