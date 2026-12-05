
param(
    [int]$Threshold = 15,
    [string]$OutDir = $PSScriptRoot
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

$report | Export-Csv -Path "$OutDir\disk-report.csv" -NoTypeInformation -Encoding UTF8

$style = @"
<style>
  body  { font-family: Segoe UI, Arial; }
  table { border-collapse: collapse; }
  th, td { border: 1px solid #ccc; padding: 4px 10px; }
  th    { background: #eee; }
  .low  { background: #f8d7da; color: #a00; font-weight: bold; }
</style>
"@

$html = $report | ConvertTo-Html -Title 'Disk Space Report' -Head $style
$html = $html -replace '<td>LOW</td>', '<td class="low">LOW</td>'
$html | Out-File -FilePath "$OutDir\disk-report.html" -Encoding UTF8