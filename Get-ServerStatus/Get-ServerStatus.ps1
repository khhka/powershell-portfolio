param(
    [string]$Path = "$PSScriptRoot\servers.csv"
)

$servers = Import-Csv -Path $Path

foreach ($new in $servers) {

    $online = Test-Connection -ComputerName ($new.IP) -Count 1 -Quiet
    Write-Output "Checking $($new.Name) $($new.IP) $online"
}

