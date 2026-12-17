param(
[string[]]$Name = @('Spooler', 'W32Time', 'Dnscache', 'LanmanWorkstation', 'EventLog')
)
$services = Get-Service -Name $Name -ErrorAction SilentlyContinue

$report = foreach ($svc in $services) {
    [PSCustomObject]@{
        Name        = $svc.Name
        DisplayName = $svc.DisplayName
        Status      = $svc.Status
        StartType   = $svc.StartType
    }
} 

$report | Sort-Object -Property Name | Format-Table -AutoSize