# Security Group
resource "aws_security_group" "main" {
  name        = "terraform-windows-sg"
  description = "Allow RDP and HTTP traffic"

  # RDP Access
  ingress {
    description = "Allow RDP"
    from_port   = 3389
    to_port     = 3389
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  # HTTP Access
  ingress {
    description = "Allow HTTP"
    from_port   = 8080
    to_port     = 8080
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "Allow WinRM HTTP"
    from_port   = 5985
    to_port     = 5985
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  # WinRM HTTPS
  ingress {
    description = "Allow WinRM HTTPS"
    from_port   = 5986
    to_port     = 5986
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

# Windows EC2 Instance
resource "aws_instance" "main" {
  ami                    = var.ami_id
  instance_type          = var.instance_type
  vpc_security_group_ids = [aws_security_group.main.id]
  key_name               = aws_key_pair.main.key_name

  get_password_data = true

  # Minimal bootstrap to enable WinRM HTTPS (5986) for Terraform provisioners
  user_data = <<-EOF
    <powershell>
    Set-NetConnectionProfile -NetworkCategory Private
    winrm quickconfig -quiet
    winrm set winrm/config/service/auth '@{Basic="true"}'
    winrm set winrm/config/service '@{AllowUnencrypted="false"}'
    $cert = New-SelfSignedCertificate -DnsName $env:COMPUTERNAME -CertStoreLocation Cert:\LocalMachine\My
    New-Item -Path WSMan:\LocalHost\Listener -Transport HTTPS -Address * -CertificateThumbPrint $cert.Thumbprint -Force
    New-NetFirewallRule -Name "WinRM HTTPS" -DisplayName "WinRM HTTPS" -Enabled True -Direction Inbound -Protocol TCP -Action Allow -LocalPort 5986
    Restart-Service winrm
    </powershell>
  EOF

  tags = {
    Name = var.instance_name
  }

  # WinRM Connection
  connection {
    type     = "winrm"
    user     = "Administrator"
    password = rsadecrypt(self.password_data, tls_private_key.main.private_key_pem)
    host     = self.public_ip
    port     = 5986
    https    = true
    insecure = true
    timeout  = "10m"
  }

  # Copy PowerShell Script
  provisioner "file" {
    source      = "${path.module}/jenkins-installation.ps1"
    destination = "C:/Windows/Temp/jenkins-installation.ps1"
  }

  # Execute PowerShell Script
  provisioner "remote-exec" {
    inline = [
      "powershell.exe -ExecutionPolicy Bypass -File C:/Windows/Temp/jenkins-installation.ps1"
    ]
  }
}

# Output Administrator Password
output "windows_admin_password" {
  value     = rsadecrypt(aws_instance.main.password_data, tls_private_key.main.private_key_pem)
  sensitive = true
}
