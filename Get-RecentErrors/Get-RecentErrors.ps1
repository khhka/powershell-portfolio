param([int]$Hours = 24,
[string[]]$LogName = @('System', 'Application'),
[string]$OutDir = $PSScriptRoot)

$since = (Get-Date).AddHours(-$Hours)

$events = Get-WinEvent -FilterHashtable @{
    LogName   = $LogName
    Level     = 2
    StartTime = $since
    } -ErrorAction SilentlyContinue

if (-not $events) {
    Write-Host "No recent errors found in $($LogName -join ', ') for the past $Hours hours."
    return
}

$report = foreach ($evt in $events) {
    [PSCustomObject]@{
        TimeCreated = $evt.TimeCreated
        Source      = $evt.ProviderName
        EventID     = $evt.Id
        Log     = $evt.LogName
        Message = ($evt.Message -split "`n")[0].Trim()
    }
}
$report | Sort-Object -Property TimeCreated -Descending | Format-Table -AutoSize
Write-Host "Top errors:"
$report |
    Group-Object -Property Source, EventID |
    Sort-Object -Property Count -Descending |
    Select-Object -First 5 |
    Select-Object -Property Count, Name

$topHtml = $report |
    Group-Object -Property Source, EventID |
    Sort-Object -Property Count -Descending |
    Select-Object -First 5 -Property Count, Name |
    ConvertTo-Html -Fragment -PreContent '<h2>Top errors</h2>'

$listHtml = $report |
    Sort-Object -Property TimeCreated -Descending |
    ConvertTo-Html -Fragment -PreContent '<h2>All errors</h2>'
   
$style = @"
<title>Recent Errors Report</title>
<style>
  body  { font-family: Segoe UI, Arial; }
  table { border-collapse: collapse; }
  th, td { border: 1px solid #ccc; padding: 4px 10px; }
  th    { background: #eee; }
</style>
"@

ConvertTo-Html  -Head $style -Body ($topHtml + $listHtml) |
    Out-File -FilePath "$OutDir\recent-errors.html" -Encoding UTF8