param(
    [string]$Path = "$PSScriptRoot\servers.csv"
)

$servers = Import-Csv -Path $Path

Write-Output $servers