# Jenkins Installation on Linux (Terraform + AWS)

Provisions an AWS EC2 Linux instance using Terraform and installs Jenkins automatically.

## What This Covers
- Provisioning VPC/Security Group/EC2 infrastructure on AWS with Terraform.
- Opening port `8080` (Jenkins UI) and port `22` (SSH) in the security group.
- Installing Java and Jenkins on Linux during instance provisioning.
- Accessing the Jenkins web UI at `http://<EC2_PUBLIC_IP>:8080` using the initial admin password.
