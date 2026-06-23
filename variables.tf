variable "aws_region" {
  description = "AWS region to deploy resources"
  type        = string
  default     = "ap-south-1"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t2.micro"
}

variable "ami_id" {
  description = "Amazon Linux 2 AMI ID for Mumbai region"
  type        = string
  default     = "ami-0f58b397bc5c1f2e8"
}

variable "project_name" {
  description = "Project name for tagging"
  type        = string
  default     = "deva-lab"
}