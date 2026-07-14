provider "aws" {
  region = "us-east-1"
}

module "ecs_fargate" {
  source = "../"

  name              = "example-app"
  vpc_id            = "vpc-12345678"
  subnet_ids        = ["subnet-aaa", "subnet-bbb", "subnet-ccc"]
  public_subnet_ids = ["subnet-public-aaa", "subnet-public-bbb"]

  internal_alb    = false
  container_port  = 8080
  container_image = "public.ecr.aws/nginx/nginx:latest"
  container_name  = "nginx"

  task_cpu    = 256
  task_memory = 512

  desired_count = 2
  min_capacity  = 1
  max_capacity  = 5

  health_check_path = "/"

  environment_variables = [
    { name = "ENV", value = "example" }
  ]

  tags = {
    Environment = "example"
    Owner       = "solomon"
  }
}
