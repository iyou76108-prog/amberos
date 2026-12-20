$ErrorActionPreference = "Continue"
Write-Host "AmberOS host audit (read-only)"
Write-Host "Windows: $([System.Environment]::OSVersion.VersionString)"
$ram = Get-CimInstance Win32_ComputerSystem
Write-Host ("Physical RAM: {0:N1} GiB" -f ($ram.TotalPhysicalMemory / 1GB))
Get-PSDrive -PSProvider FileSystem | ForEach-Object {
    $drive = Get-CimInstance Win32_LogicalDisk -Filter "DeviceID='$($_.Name):'" -ErrorAction SilentlyContinue
    if ($drive) {
        Write-Host ("{0} free: {1:N1} GiB / {2:N1} GiB" -f $drive.DeviceID, ($drive.FreeSpace / 1GB), ($drive.Size / 1GB))
    }
}
if (Get-Command wsl.exe -ErrorAction SilentlyContinue) {
    Write-Host "WSL status:"
    wsl.exe --status
} else {
    Write-Host "WSL: not installed"
}
