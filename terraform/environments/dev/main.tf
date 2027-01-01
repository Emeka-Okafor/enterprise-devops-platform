# Development Environment

module "infrastructure" {
  source = "../../"

  environment  = "dev"
  aws_region   = "us-east-1"
  project_name = "enterprise-devops-platform"
}
