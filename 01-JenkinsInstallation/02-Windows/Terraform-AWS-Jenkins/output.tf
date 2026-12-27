# EC2 Instance Outputs
output "instance_id" {
  description = "Windows EC2 instance ID"
  value       = aws_instance.main.id
}

output "instance_arn" {
  description = "Windows EC2 instance ARN"
  value       = aws_instance.main.arn
}

output "public_ip" {
  description = "Windows EC2 public IP address"
  value       = aws_instance.main.public_ip
}

output "private_ip" {
  description = "Windows EC2 private IP address"
  value       = aws_instance.main.private_ip
}

output "public_dns" {
  description = "Windows EC2 public DNS"
  value       = aws_instance.main.public_dns
}

output "instance_type" {
  description = "Windows EC2 instance type"
  value       = aws_instance.main.instance_type
}

output "availability_zone" {
  description = "EC2 availability zone"
  value       = aws_instance.main.availability_zone
}

# Windows Remote Desktop Outputs
output "rdp_connection" {
  description = "Windows Remote Desktop connection"
  value       = "${aws_instance.main.public_ip}:3389"
}

output "administrator_username" {
  description = "Windows Administrator username"
  value       = "Administrator"
}

output "administrator_password" {
  description = "Windows Administrator password"
  value       = rsadecrypt(aws_instance.main.password_data, tls_private_key.main.private_key_pem)
  sensitive   = true
}

# Website URL
output "website_url" {
  description = "Website URL"
  value       = "http://${aws_instance.main.public_ip}:8080"
}

# Security Group Outputs
output "security_group_id" {
  description = "Created Security Group ID"
  value       = aws_security_group.main.id
}

output "security_group_name" {
  description = "Created Security Group name"
  value       = aws_security_group.main.name
}

# KeyPair Outputs
output "key_pair_name" {
  description = "Created AWS Key Pair name"
  value       = aws_key_pair.main.key_name
}

output "key_pair_id" {
  description = "Created AWS Key Pair ID"
  value       = aws_key_pair.main.key_pair_id
}

output "private_key" {
  description = "Generated private key"
  value       = tls_private_key.main.private_key_pem
  sensitive   = true
}