output "ec2_instance_id" {
  description = "The ID of the EC2 instance"
  value       = aws_instance.my_ec2.id
}

output "ec2_public_ip" {
  description = "Public IP of EC2 instance"
  value       = aws_instance.my_ec2.public_ip
}

output "ec2_security_group" {
  description = "Security Group ID of EC2"
  value       = aws_security_group.my_sg.id
}

output "ec2_subnet" {
  description = "Subnet ID of EC2"
  value       = data.aws_subnets.default_vpc.ids[0]
}

output "ec2_vpc" {
  description = "VPC ID of EC2"
  value       = data.aws_vpc.default.id
}
