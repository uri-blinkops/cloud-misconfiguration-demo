variable "aws_region" {
  description = "AWS region for demo resources"
  type        = string
  default     = "us-east-1"
}

variable "vpc_id" {
  description = "VPC where the security group will be created"
  type        = string
}

variable "allowed_ssh_cidr" {
  description = "Approved CIDR allowed to access the bastion host"
  type        = string
  default     = "10.0.0.0/16"
}
