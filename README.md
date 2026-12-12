# PowerShell Portfolio

PowerShell scripts for Windows administration and IT support automation.

I'm an IT support and Windows administration specialist with 15+ years
of experience in enterprise IT. I use PowerShell to automate routine
checks and reporting.

## Scripts

| Script | Description | Key techniques |
|---|---|---|
| [Get-ServerStatus](Get-ServerStatus/) | Pings servers from a CSV list and saves availability to JSON | `Import-Csv`, `Test-Connection`, `ConvertTo-Json` |
| [Get-DiskSpaceReport](Get-DiskSpaceReport/) | Checks free space on local disks, flags disks below a threshold and exports a CSV and HTML report | `Get-CimInstance`, `Export-Csv`, `ConvertTo-Html` |
| [Get-RecentErrors](Get-RecentErrors/) | Finds recent errors in Windows event logs, shows the most frequent ones and saves an HTML report | `Get-WinEvent`, `Group-Object`, `ConvertTo-Html -Fragment` |


Each script has its own README with usage examples.

## Requirements

- Windows PowerShell 5.1 or PowerShell 7+
- Run scripts from their own folder or pass full paths as parameters

## How to run

```powershell
git clone https://github.com/khhka/powershell-portfolio.git
cd powershell-portfolio\<ScriptName>
.\<ScriptName>.ps1
```

For example:

```powershell
cd powershell-portfolio\Get-DiskSpaceReport
.\Get-DiskSpaceReport.ps1
```

If script execution is blocked:

```powershell
Set-ExecutionPolicy -Scope CurrentUser RemoteSigned
```

## License

MIT