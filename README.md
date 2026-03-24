# dotnet-winget-install

> Silent Windows installer for .NET SDKs, Hosting Bundles, and common dev tools via winget.

## What it installs

- .NET SDK 10 (latest)
- .NET SDK 8 (latest)
- .NET Hosting Bundle 10
- .NET Hosting Bundle 8
- Notepad++
- SoapUI
- Postman

## Usage

```powershell
# Run as Administrator
.\dotnet-install-all.ps1
```

## Requirements

- Windows 10/11
- PowerShell 5.1+
- winget (recommended, falls back to dot.net install scripts)

## Notes

- All installations are silent/headless
- Existing installations are detected and skipped
- Requires Administrator privileges for .NET Hosting Bundle
