param(
    [string]$Path = "$PSScriptRoot\servers.csv"
)

$servers = Import-Csv -Path $Path

$results = foreach ($new in $servers) {

    $online = Test-Connection -ComputerName ($new.IP) -Count 1 -Quiet

    [PSCustomObject]@{
        Name   = $new.Name
        IP     = $new.IP
        Role   = $new.Role
        Online = $online
}}

$results


