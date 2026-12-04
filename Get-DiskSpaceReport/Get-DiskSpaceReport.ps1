$disks = Get-CimInstance -ClassName Win32_LogicalDisk -Filter "DriveType=3"

$report = foreach ($disk in $disks) {
    [PSCustomObject]@{
        Drive       = $disk.DeviceID
        SizeGB      = [math]::Round($disk.Size / 1GB, 2)
        FreeGB      = [math]::Round($disk.FreeSpace / 1GB, 2)
        FreePercent = [math]::Round(($disk.FreeSpace / $disk.Size) * 100, 2)
    }
}

$report
