# Jenkins Installation on Windows (Terraform + AWS)

Provisions an AWS EC2 Windows Server instance using Terraform and installs Jenkins via WinRM provisioners.

## What This Covers
- Provisioning a Windows EC2 instance and security group (RDP `3389`, WinRM `5985`/`5986`, Jenkins `8080`) with Terraform.
- Bootstrapping WinRM HTTPS (`5986`) via `user_data` so Terraform `file` and `remote-exec` provisioners can connect.
- Installing OpenJDK and Jenkins LTS silently using `jenkins-installation.ps1`.
- Opening port `8080` in Windows Firewall and retrieving the initial admin password.
