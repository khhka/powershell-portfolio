param([int]$Hours = 24,
[string[]]$LogName = @('System', 'Application'))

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
        Message = ($evt.Message -split "`n")[0]
    }
}
$report | Sort-Object -Property TimeCreated -Descending
