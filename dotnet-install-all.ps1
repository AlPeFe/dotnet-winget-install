# dotnet-install-all.ps1
# Windows silent installer for .NET SDKs, Hosting Bundles, and common tools via winget
# Run as Administrator

$ErrorActionPreference = "Stop"

Write-Host "========================================" -ForegroundColor Cyan
Write-Host " .NET & Dev Tools Silent Installer" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# --- Helper ---
function Install-WingetIfNeeded {
    if (-not (Get-Command winget -ErrorAction SilentlyContinue)) {
        Write-Host "[winget] Not found. Installing WinGet..." -ForegroundColor Yellow
        Write-Host "Please install WinGet from Microsoft Store manually if this fails." -ForegroundColor Yellow
    }
}

# --- .NET SDK 10 ---
Write-Host "[1/7] Checking .NET SDK 10..." -ForegroundColor Magenta
$dotnet10 = dotnet --list-sdks 2>$null | Select-String "10\."
if (-not $dotnet10) {
    Write-Host "Installing .NET SDK 10 (latest)..." -ForegroundColor Yellow
    # winget install Microsoft.dotnet-sdk.10 --silent --accept-package-agreements --accept-source-agreements
    # Fallback direct download
    Invoke-WebRequest -Uri "https://dot.net/v1/dotnet-install.ps1" -OutFile "$env:TEMP\dotnet-install-10.ps1"
    & "$env:TEMP\dotnet-install-10.ps1" -Channel 10.0 -Install
    Remove-Item "$env:TEMP\dotnet-install-10.ps1" -Force
} else {
    Write-Host "  .NET SDK 10 already installed: $dotnet10" -ForegroundColor Green
}

# --- .NET SDK 8 ---
Write-Host "[2/7] Checking .NET SDK 8..." -ForegroundColor Magenta
$dotnet8 = dotnet --list-sdks 2>$null | Select-String "8\."
if (-not $dotnet8) {
    Write-Host "Installing .NET SDK 8 (latest)..." -ForegroundColor Yellow
    Invoke-WebRequest -Uri "https://dot.net/v1/dotnet-install.ps1" -OutFile "$env:TEMP\dotnet-install-8.ps1"
    & "$env:TEMP\dotnet-install-8.ps1" -Channel 8.0 -Install
    Remove-Item "$env:TEMP\dotnet-install-8.ps1" -Force
} else {
    Write-Host "  .NET SDK 8 already installed: $dotnet8" -ForegroundColor Green
}

# --- .NET Hosting Bundle 10 ---
Write-Host "[3/7] Checking .NET Hosting Bundle 10..." -ForegroundColor Magenta
$hosting10 = Get-ItemProperty "HKLM:\SOFTWARE\Microsoft\ASP.NET Core\10.0" -ErrorAction SilentlyContinue
if (-not $hosting10) {
    Write-Host "Installing .NET Hosting Bundle 10..." -ForegroundColor Yellow
    $installer = "$env:TEMP\aspnetcore-10.exe"
    Invoke-WebRequest -Uri "https://dotnet.microsoft.com/permalink/dotnet-core-apphost-pack-10" -OutFile $installer
    Start-Process -FilePath $installer -ArgumentList "/install", "/quiet", "/norestart" -Wait
    Remove-Item $installer -Force
} else {
    Write-Host "  .NET Hosting Bundle 10 already installed" -ForegroundColor Green
}

# --- .NET Hosting Bundle 8 ---
Write-Host "[4/7] Checking .NET Hosting Bundle 8..." -ForegroundColor Magenta
$hosting8 = Get-ItemProperty "HKLM:\SOFTWARE\Microsoft\ASP.NET Core\8.0" -ErrorAction SilentlyContinue
if (-not $hosting8) {
    Write-Host "Installing .NET Hosting Bundle 8..." -ForegroundColor Yellow
    $installer = "$env:TEMP\aspnetcore-8.exe"
    Invoke-WebRequest -Uri "https://dotnet.microsoft.com/permalink/dotnet-core-apphost-pack-8" -OutFile $installer
    Start-Process -FilePath $installer -ArgumentList "/install", "/quiet", "/norestart" -Wait
    Remove-Item $installer -Force
} else {
    Write-Host "  .NET Hosting Bundle 8 already installed" -ForegroundColor Green
}

# --- Notepad++ ---
Write-Host "[5/7] Checking Notepad++..." -ForegroundColor Magenta
$np = Get-ItemProperty "HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\Notepad++" -ErrorAction SilentlyContinue
if (-not $np) {
    Write-Host "Installing Notepad++ via winget..." -ForegroundColor Yellow
    winget install Notepad++.Notepad++ --silent --accept-package-agreements --accept-source-agreements
} else {
    Write-Host "  Notepad++ already installed: $($np.DisplayVersion)" -ForegroundColor Green
}

# --- SoapUI ---
Write-Host "[6/7] Checking SoapUI..." -ForegroundColor Magenta
$soapui = Get-ItemProperty "HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\SoapUI" -ErrorAction SilentlyContinue
if (-not $soapui) {
    Write-Host "Installing SoapUI via winget..." -ForegroundColor Yellow
    winget install SmartBear.SoapUI.5.8.0 --silent --accept-package-agreements --accept-source-agreements
} else {
    Write-Host "  SoapUI already installed" -ForegroundColor Green
}

# --- Postman ---
Write-Host "[7/7] Checking Postman..." -ForegroundColor Magenta
$postman = Get-ItemProperty "HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\Postman" -ErrorAction SilentlyContinue
if (-not $postman) {
    Write-Host "Installing Postman via winget..." -ForegroundColor Yellow
    winget install Postman.Postman --silent --accept-package-agreements --accept-source-agreements
} else {
    Write-Host "  Postman already installed" -ForegroundColor Green
}

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host " Installation complete!" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Installed .NET SDKs:" -ForegroundColor White
dotnet --list-sdks
Write-Host ""
Write-Host "Installed .NET Runtimes:" -ForegroundColor White
dotnet --list-runtimes
