module "vpc" {
  source = "./modules/vpc"

  vpc_cidr    = "10.0.0.0/16"
  name        = "${var.project_name}-${var.environment}-vpc"
  environment = var.environment
}
