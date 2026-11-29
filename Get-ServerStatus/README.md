# Get-ServerStatus

Reads a list of servers from a CSV file, pings each one and reports
whether it is online. Results are shown as a table and saved to a JSON file.

## Usage

```powershell
# Use servers.csv from the script folder, save status.json next to it
.\Get-ServerStatus.ps1

# Custom input and output paths
.\Get-ServerStatus.ps1 -Path C:\data\servers.csv -Out C:\reports\status.json
```

## Input

A CSV file with three columns: `Name`, `IP`, `Role`.

```csv
Name,IP,Role
DC01,192.168.1.10,DomainController
FS01,192.168.1.20,FileServer
WEB01,8.8.8.8,WebServer
```

## Output

Console:

```
Name  IP           Role             Online
----  --           ----             ------
DC01  192.168.1.10 DomainController  False
FS01  192.168.1.20 FileServer        False
WEB01 8.8.8.8      WebServer          True
```

JSON file (`status.json`):

```json
[
    {
        "Name":  "WEB01",
        "IP":  "8.8.8.8",
        "Role":  "WebServer",
        "Online":  true
    }
]
```

## Requirements

Windows PowerShell 5.1 or PowerShell 7+