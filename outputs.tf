output "vpc_id" {
  description = "VPC ID"
  value       = aws_vpc.lab_vpc.id
}

output "linux_1_public_ip" {
  description = "Public IP of Linux target 1"
  value       = aws_instance.target_linux_1.public_ip
}

output "linux_2_public_ip" {
  description = "Public IP of Linux target 2"
  value       = aws_instance.target_linux_2.public_ip
}

output "linux_1_instance_id" {
  description = "Instance ID of Linux target 1"
  value       = aws_instance.target_linux_1.id
}

output "linux_2_instance_id" {
  description = "Instance ID of Linux target 2"
  value       = aws_instance.target_linux_2.id
}