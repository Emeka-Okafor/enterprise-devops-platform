variable "name" {
  description = "Name of the Application Load Balancer"
  type        = string
}

variable "environment" {
  description = "Deployment environment"
  type        = string
}

variable "vpc_id" {
  description = "ID of the VPC where the ALB will be deployed"
  type        = string
}

variable "public_subnet_ids" {
  description = "Public subnet IDs for the Application Load Balancer"
  type        = list(string)
}

variable "target_port" {
  description = "Port on which the application receives traffic"
  type        = number
  default     = 80
}

variable "health_check_path" {
  description = "Health check endpoint for the application"
  type        = string
  default     = "/"
}
