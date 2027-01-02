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

  vpc_id            = module.vpc.vpc_id

  public_subnet_ids = module.vpc.public_subnet_ids

  target_port       = 80
  health_check_path = "/"
}

# Auto Scaling Group Module

module "asg" {
  source = "./modules/asg"

  name        = "edp-${var.environment}-asg"
  environment = var.environment

  # VPC Configuration
  vpc_id            = module.vpc.vpc_id
  private_subnet_ids = module.vpc.private_subnet_ids

  # Application Load Balancer Configuration
  alb_security_group_id = module.alb.alb_security_group_id
  target_group_arns     = [module.alb.target_group_arn]

  # EC2 Configuration
  ami_id        = var.ami_id
  instance_type = "t3.micro"

  min_size         = 1
  max_size         = 3
  desired_capacity = 2
}
