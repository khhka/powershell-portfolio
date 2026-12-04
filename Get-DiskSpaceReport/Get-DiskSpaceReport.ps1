
param(
    [int]$Threshold = 70
)

$disks = Get-CimInstance -ClassName Win32_LogicalDisk -Filter "DriveType=3"

$report = foreach ($disk in $disks) {
    $freePercent = [math]::Round(($disk.FreeSpace / $disk.Size) * 100, 2)

    if ($freePercent -lt $Threshold) {
        $status = 'LOW'
    }
    else {
        $status = 'OK'
    }

    [PSCustomObject]@{
        Drive       = $disk.DeviceID
        SizeGB      = [math]::Round($disk.Size / 1GB, 2)
        FreeGB      = [math]::Round($disk.FreeSpace / 1GB, 2)
        FreePercent = $freePercent
        Status      = $status
    }
}

$report

$report | Export-Csv -Path "C:\temp\disk-report.csv" -NoTypeInformation -Encoding UTF8

$report | ConvertTo-Html -Title 'Disk Space Report' | Out-File -FilePath "C:\temp\disk-report.html" -Encoding UTF8