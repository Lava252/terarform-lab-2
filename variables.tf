variable "region" {
  description = "AWS region"
}

variable "vpc_cidr" {
  description = "VPC CIDR block"
}

variable "subnet_cidrs" {
  description = "List of subnet CIDRs"
  type        = list(string)
}

variable "instance_type" {
  description = "EC2 instance type"
}

variable "ami_id" {
  description = "AMI ID"
}

variable "key_name" {
  description = "SSH key name"
}

