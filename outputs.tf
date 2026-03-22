output "security_group_id" {
  description = "ID of the demo bastion security group"
  value       = aws_security_group.bastion_sg.id
}
