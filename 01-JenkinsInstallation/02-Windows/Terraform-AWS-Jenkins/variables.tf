variable "aws_region" {
  description = "Aws region"
  type        = string

}
variable "ami_id" {
  description = "Windows Server AMI ID"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.medium"
}

variable "instance_name" {
  description = "Windows EC2 instance name"
  type        = string
  default     = "terraform-windows-jenkins"
}

variable "key_name" {
  description = "AWS EC2 Key Pair name"
  type        = string
}
