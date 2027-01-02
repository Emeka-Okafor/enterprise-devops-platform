# Development Environment

module "infrastructure" {
  source = "../../"

  environment  = var.environment
  aws_region   = var.aws_region
  project_name = var.project_name

  ami_id = var.ami_id
}
