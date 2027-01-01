# Development Environment Outputs

output "environment" {
  description = "Deployment environment"
  value       = module.infrastructure.environment
}

output "aws_region" {
  description = "AWS region"
  value       = module.infrastructure.aws_region
}

output "vpc_id" {
  description = "Development VPC ID"
  value       = module.infrastructure.vpc_id
}

output "public_subnet_ids" {
  description = "Development public subnet IDs"
  value       = module.infrastructure.public_subnet_ids
}

output "private_subnet_ids" {
  description = "Development private subnet IDs"
  value       = module.infrastructure.private_subnet_ids
}
