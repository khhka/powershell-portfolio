param([int]$Hours = 24)
$since = (Get-Date).AddHours(-$Hours)


$events = Get-WinEvent -FilterHashtable @{
    LogName   = 'System'
    Level     = 2
    StartTime = $since
    } -ErrorAction SilentlyContinue

if (-not $events) {
    Write-Host "No recent errors found in the System log for the past $Hours hours."
    return
}

$report = foreach ($evt in $events) {
    [PSCustomObject]@{
        TimeCreated = $evt.TimeCreated
        Source      = $evt.ProviderName
        EventID     = $evt.Id
        Message = ($evt.Message -split "`n")[0]
    }
}
$report | Sort-Object -Property TimeCreated -Descending
