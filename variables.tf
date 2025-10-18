variable "ami_id" {
  description = "AMI ID for EC2"
  default     = "ami-0c02fb55956c7d316"
}

variable "instance_map" {
  description = "Map of instance names and types"
  default = {
    "Dev-Server"     = "t2.micro"
    "Stage-Server"   = "t2.micro"
    "Prod-Server"    = "t2.small"
  }
}
