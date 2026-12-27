# Update Windows
Write-Host "Starting Windows configuration..."

# Install Chocolatey
Set-ExecutionPolicy Bypass -Scope Process -Force

[System.Net.ServicePointManager]::SecurityProtocol = [System.Net.ServicePointManager]::SecurityProtocol -bor 3072

if (!(Get-Command choco.exe -ErrorAction SilentlyContinue)) {
    Invoke-Expression ((New-Object System.Net.WebClient).DownloadString('https://community.chocolatey.org/install.ps1'))
}

# Install Java
choco install temurin17 -y

# Install Jenkins
choco install jenkins -y

# Start Jenkins Service
Start-Service -Name Jenkins

Set-Service -Name Jenkins -StartupType Automatic

Write-Host "Jenkins installation completed."