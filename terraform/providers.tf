provider "aws" {
  region = var.aws_region

  default_tags {
    tags = {
      Project     = "enterprise-devops-platform"
      Environment = var.environment
      ManagedBy   = "Terraform"
    }
  }
}
