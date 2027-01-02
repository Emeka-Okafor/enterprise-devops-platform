variable "aws_region" {
  description = "AWS region for the staging environment"
  type        = string
  default     = "us-east-1"
}

variable "environment" {
  description = "Deployment environment"
  type        = string
  default     = "staging"
}

variable "project_name" {
  description = "Name of the infrastructure project"
  type        = string
  default     = "enterprise-devops-platform"
}

variable "ami_id" {
  description = "Amazon Linux AMI ID for EC2 instances"
  type        = string
}
