provider "aws" {
  region = var.aws_region
}

resource "aws_security_group" "bastion_sg" {
  name        = "demo-bastion-sg"
  description = "Security group for demo bastion host"
  vpc_id      = var.vpc_id

  ingress {
    description = "SSH from anywhere - intentionally vulnerable for demo"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = [var.allowed_ssh_cidr]
  }

  egress {
    description = "Allow all outbound"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = [var.allowed_ssh_cidr]
  }

  tags = {
    Name        = "demo-bastion-sg"
    Environment = "prod"
    Owner       = "cloud-team"
  }
}
