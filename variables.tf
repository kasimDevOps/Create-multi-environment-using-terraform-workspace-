variable "instance_count" {
  description = "Number of instances to create"
  default     = 3
}

variable "ami_id" {
  description = "AMI ID for EC2"
  default     = "ami-0c02fb55956c7d316" # Example for Ubuntu
}

variable "instance_type" {
  description = "Type of EC2 instance"
  default     = "t2.micro"
}
