########################################################
# Fetch Default VPC
########################################################
data "aws_vpc" "default" {
  default = true
}

########################################################
# Fetch Subnets in Default VPC
########################################################
data "aws_subnets" "default" {
  filter {
    name   = "vpc-id"
    values = [data.aws_vpc.default.id]
  }
}

########################################################
# Key Pair
########################################################
resource "aws_key_pair" "my_key" {
  key_name   = "terraform-key"
  public_key = file("C:\\Users\\kasim\\.ssh\\id_rsa.pub")  # <-- Your actual .pub file path
}

########################################################
# Security Group
########################################################
resource "aws_security_group" "my_sg" {
  name        = "terraform-sg"
  description = "Allow SSH and HTTP"
  vpc_id      = data.aws_vpc.default.id

  ingress {
    description = "SSH"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["49.36.12.34/32"]  # <-- Replace with your actual public IP
  }

  ingress {
    description = "HTTP"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "Terraform-SG"
  }
}

########################################################
# EC2 Instance
########################################################
resource "aws_instance" "my_ec2" {
  ami                    = "ami-0360c520857e3138f"  # Ubuntu 22.04 in ap-south-1
  instance_type          = "t2.micro"
  key_name               = aws_key_pair.my_key.key_name
  vpc_security_group_ids = [aws_security_group.my_sg.id]
  subnet_id              = data.aws_subnets.default.ids[0]

  tags = {
    Name = "Terraform-EC2"
  }
}
