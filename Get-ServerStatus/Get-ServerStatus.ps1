param(
    [string]$Path = "$PSScriptRoot\servers.csv"
)

$servers = Import-Csv -Path $Path


foreach ($new in $servers) {
    Write-Output "Checking $($new.Name) $($new.IP)..."
}