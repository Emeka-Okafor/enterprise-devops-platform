# Staging Environment Outputs

output "environment" {
  description = "Deployment environment"
  value       = module.infrastructure.environment
}

output "aws_region" {
  description = "AWS region"
  value       = module.infrastructure.aws_region
}

output "vpc_id" {
  description = "Staging VPC ID"
  value       = module.infrastructure.vpc_id
}

output "public_subnet_ids" {
  description = "Staging public subnet IDs"
  value       = module.infrastructure.public_subnet_ids
}

output "private_subnet_ids" {
  description = "Staging private subnet IDs"
  value       = module.infrastructure.private_subnet_ids
}
