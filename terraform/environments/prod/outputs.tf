# Production Environment Outputs

output "environment" {
  description = "Deployment environment"
  value       = module.infrastructure.environment
}

output "aws_region" {
  description = "AWS region"
  value       = module.infrastructure.aws_region
}

output "vpc_id" {
  description = "Production VPC ID"
  value       = module.infrastructure.vpc_id
}

output "public_subnet_ids" {
  description = "Production public subnet IDs"
  value       = module.infrastructure.public_subnet_ids
}

output "private_subnet_ids" {
  description = "Production private subnet IDs"
  value       = module.infrastructure.private_subnet_ids
}
