module "vpc" {
  source = "./modules/vpc"

  vpc_cidr    = "10.0.0.0/16"
  name        = "${var.project_name}-${var.environment}-vpc"
  environment = var.environment
}

# Application Load Balancer Module

module "alb" {
  source = "./modules/alb"

  name        = "edp-${var.environment}-alb"
  environment = var.environment

  vpc_id = module.vpc.vpc_id

  public_subnet_ids = module.vpc.public_subnet_ids

  target_port       = 80
  health_check_path = "/"
}
