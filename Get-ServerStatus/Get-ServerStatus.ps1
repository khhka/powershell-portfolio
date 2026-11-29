param(
    [string]$Path = "$PSScriptRoot\servers.csv",
    [string]$Out = "$PSScriptRoot\status.json"
)

$servers = Import-Csv -Path $Path

$results = foreach ($new in $servers) {
    $online = Test-Connection -ComputerName ($new.IP) -Count 1 -Quiet

    [PSCustomObject]@{
        Name   = $new.Name
        IP     = $new.IP
        Role   = $new.Role
        Online = $online
    }
}
$results
$results | ConvertTo-Json | Out-File -FilePath $Out -Encoding UTF8


