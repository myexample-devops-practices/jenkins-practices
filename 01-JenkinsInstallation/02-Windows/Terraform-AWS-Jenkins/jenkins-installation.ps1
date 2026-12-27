$ErrorActionPreference = "Stop"
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12

$workDir = "C:\Windows\Temp\jenkins-setup"
New-Item -ItemType Directory -Path $workDir -Force | Out-Null

# 1. Install Eclipse Temurin OpenJDK 17
$jdkMsi = Join-Path $workDir "temurin-jdk17.msi"
$jdkUrl = "https://api.adoptium.net/v3/installer/latest/17/ga/windows/x64/jdk/hotspot/normal/eclipse"
Write-Output "Downloading OpenJDK 17..."
Invoke-WebRequest -Uri $jdkUrl -OutFile $jdkMsi -UseBasicParsing

Write-Output "Installing OpenJDK 17..."
$jdkProc = Start-Process msiexec.exe -ArgumentList "/i `"$jdkMsi`" ADDLOCAL=FeatureMain,FeatureEnvironment,FeatureJarFileRunWith,FeatureJavaHome /qn /norestart" -Wait -PassThru
if ($jdkProc.ExitCode -ne 0) {
    throw "OpenJDK 17 installation failed with exit code $($jdkProc.ExitCode)"
}

# 2. Install Jenkins LTS
$jenkinsMsi = Join-Path $workDir "jenkins.msi"
$jenkinsUrl = "https://get.jenkins.io/windows-stable/latest/jenkins.msi"
Write-Output "Downloading Jenkins LTS..."
Invoke-WebRequest -Uri $jenkinsUrl -OutFile $jenkinsMsi -UseBasicParsing

Write-Output "Installing Jenkins LTS..."
$jenkinsProc = Start-Process msiexec.exe -ArgumentList "/i `"$jenkinsMsi`" /qn /norestart" -Wait -PassThru
if ($jenkinsProc.ExitCode -ne 0) {
    throw "Jenkins installation failed with exit code $($jenkinsProc.ExitCode)"
}

# 3. Open port 8080 in Windows Firewall
if (-not (Get-NetFirewallRule -DisplayName "Jenkins 8080" -ErrorAction SilentlyContinue)) {
    New-NetFirewallRule -Name "Jenkins-8080" -DisplayName "Jenkins 8080" -Enabled True -Direction Inbound -Protocol TCP -Action Allow -LocalPort 8080 | Out-Null
}

# 4. Ensure Jenkins service is running
Start-Service -Name "Jenkins" -ErrorAction SilentlyContinue
Get-Service -Name "Jenkins"

# 5. Print initial admin password if generated
$secretFile = "C:\ProgramData\Jenkins\.jenkins\secrets\initialAdminPassword"
for ($i = 0; $i -lt 12; $i++) {
    if (Test-Path $secretFile) {
        Write-Output "Initial Admin Password:"
        Get-Content $secretFile
        break
    }
    Start-Sleep -Seconds 5
}
