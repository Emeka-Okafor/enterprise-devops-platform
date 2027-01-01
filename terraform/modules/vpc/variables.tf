variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "name" {
  description = "Name of the VPC"
  type        = string
  default     = "enterprise-devops-vpc"
}

variable "environment" {
  description = "Deployment environment"
  type        = string
  default     = "dev"
}
