# PowerShell Portfolio

PowerShell scripts for Windows administration and IT support automation.

I'm an IT support and Windows administration specialist with 15+ years
of experience in enterprise IT. I use PowerShell to automate routine
checks and reporting.

## Scripts

| Script | Description |
|---|---|
| [Get-ServerStatus](Get-ServerStatus/) | Pings servers from a CSV list and saves availability to JSON |

## Requirements

- Windows PowerShell 5.1 or PowerShell 7+
- Run scripts from their own folder or pass full paths as parameters

## How to run

```powershell
git clone https://github.com/khhka/powershell-portfolio.git
cd powershell-portfolio\Get-ServerStatus
.\Get-ServerStatus.ps1
```

If script execution is blocked:

```powershell
Set-ExecutionPolicy -Scope CurrentUser RemoteSigned
```

## License

MIT
