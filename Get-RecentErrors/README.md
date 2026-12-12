# Get-RecentErrors

Collects error events from Windows event logs for a recent time period,
shows the most frequent errors and saves an HTML report.
Useful for quick troubleshooting: see what keeps failing instead of
scrolling through hundreds of events.

## Usage

```powershell
# Errors from System and Application logs for the last 24 hours
.\Get-RecentErrors.ps1

# Last 4 hours only
.\Get-RecentErrors.ps1 -Hours 4

# Application log only
.\Get-RecentErrors.ps1 -LogName Application

# Save the report to another folder
.\Get-RecentErrors.ps1 -OutDir C:\Reports
```

## Parameters

| Parameter | Default | Description |
|---|---|---|
| `Hours` | `24` | How many hours back to look for errors |
| `LogName` | `System`, `Application` | One or more event logs to check |
| `OutDir` | Script folder | Folder where the HTML report is saved |

## Output

Console — all errors, newest first, followed by the top 5 most frequent:

```
TimeCreated           Source                   EventID Log         Message
-----------           ------                   ------- ---         -------
12/12/2026 9:15:02 AM Service Control Manager     7031 System      The Print Spooler service terminated unexpectedly.
12/12/2026 8:40:11 AM Application Error           1000 Application Faulting application name: app.exe
12/12/2026 8:02:45 AM Service Control Manager     7031 System      The Print Spooler service terminated unexpectedly.

Top errors:

Count Name
----- ----
    2 Service Control Manager, 7031
    1 Application Error, 1000
```

If no errors are found, the script prints a short message instead of an error.

File:

- `recent-errors.html` — report with two tables: top errors and the full list

## How it works

- Reads event logs with `Get-WinEvent -FilterHashtable` (filtering by log,
  level and time is done by the event log service, which is much faster
  than filtering with `Where-Object`)
- Level `2` = Error; `StartTime` is calculated from the `-Hours` parameter
- Keeps only the first line of each message for a compact view
- Groups errors by source and event ID with `Group-Object` to find repeats
- Builds one HTML page from two table fragments (`ConvertTo-Html -Fragment`)

## Requirements

- Windows PowerShell 5.1 or PowerShell 7+
- Reading the Security log requires administrator rights
  (System and Application logs do not)