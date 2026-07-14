# =============================================================================
# Complete Example — ECS Fargate Module
# =============================================================================
# Provisions a public-facing containerized service composed with the companion
# VPC module:
#   - Dedicated VPC with public + private subnets
#   - Internet-facing ALB in the public subnets
#   - Fargate tasks in the private subnets
#   - Target-tracking auto-scaling on CPU and memory
#   - Environment variables and custom health check
# =============================================================================

terraform {
  required_version = ">= 1.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 5.0"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}

module "vpc" {
  source = "github.com/1solomonwakhungu/terraform-aws-vpc?ref=v1.0.0"

  name            = "ecs-prod"
  cidr            = "10.40.0.0/16"
  azs             = ["us-east-1a", "us-east-1b"]
  public_subnets  = ["10.40.1.0/24", "10.40.2.0/24"]
  private_subnets = ["10.40.101.0/24", "10.40.102.0/24"]

  enable_nat_gateway = true
  single_nat_gateway = true

  tags = {
    Environment = "production"
    Service     = "web-api"
  }
}

module "ecs_fargate" {
  source = "../../"

  name              = "web-api"
  vpc_id            = module.vpc.vpc_id
  subnet_ids        = module.vpc.private_subnet_ids
  public_subnet_ids = module.vpc.public_subnet_ids

  # Internet-facing load balancer.
  internal_alb    = false
  container_name  = "web-api"
  container_image = "public.ecr.aws/nginx/nginx:1.27"
  container_port  = 80

  task_cpu    = 512
  task_memory = 1024

  container_cpu    = 512
  container_memory = 1024

  desired_count = 3
  min_capacity  = 2
  max_capacity  = 10

  cpu_target_value    = 60
  memory_target_value = 70

  health_check_path     = "/"
  log_retention_in_days = 90

  environment_variables = [
    { name = "ENV", value = "production" },
    { name = "LOG_LEVEL", value = "info" },
  ]

  tags = {
    Environment = "production"
    Team        = "backend"
  }
}

output "alb_dns_name" {
  description = "Public DNS name of the load balancer"
  value       = module.ecs_fargate.alb_dns_name
}

output "cluster_name" {
  description = "Name of the ECS cluster"
  value       = module.ecs_fargate.cluster_name
}

output "service_name" {
  description = "Name of the ECS service"
  value       = module.ecs_fargate.service_name
}
