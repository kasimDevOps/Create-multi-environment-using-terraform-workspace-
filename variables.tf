variable "environment" {
  description = "Environment name (dev, stage, prod)"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
}

variable "instance_count" {
  description = "Number of EC2 instances"
  type        = number
}

variable "tags" {
  description = "Common tags for resources"
  type        = map(string)
}
