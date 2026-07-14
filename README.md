# ECS Fargate Module

A production-grade Terraform module for creating AWS ECS Fargate services with ALB, auto-scaling, and full observability.

## Features

- ECS cluster with Container Insights enabled
- ECS service with Fargate launch type
- Task definition (configurable CPU, memory, containers, environment variables)
- Internal or public ALB with target group
- ALB listener (HTTP) with health checks
- CloudWatch log group with configurable retention
- IAM execution role and task role
- Security groups for ALB and ECS tasks (least privilege)
- Auto-scaling with target tracking (CPU and memory)
- Consistent tagging across all resources

## Usage

```hcl
module "ecs" {
  source = "./modules/ecs-fargate"

  name      = "production-app"
  vpc_id    = module.vpc.vpc_id
  subnet_ids = module.vpc.private_subnet_ids
  public_subnet_ids = module.vpc.public_subnet_ids

  internal_alb   = false
  container_port = 8080
  container_image = "public.ecr.aws/myrepo/myapp:latest"
  container_name = "myapp"

  task_cpu    = 512
  task_memory = 1024

  desired_count = 3
  min_capacity  = 2
  max_capacity  = 20

  cpu_target_value    = 65
  memory_target_value = 70

  health_check_path = "/health"

  environment_variables = [
    { name = "ENV", value = "production" },
    { name = "LOG_LEVEL", value = "info" }
  ]

  tags = {
    Environment = "production"
    Owner       = "platform-team"
  }
}
```

## Requirements

| Name | Version |
|------|---------|
| terraform | >= 1.0 |
| aws | >= 5.0 |

## Providers

| Name | Version |
|------|---------|
| aws | >= 5.0 |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|----------|
| name | Name prefix for all ECS resources | `string` | `"my-ecs-app"` | No |
| vpc_id | VPC ID | `string` | n/a | Yes |
| subnet_ids | Subnet IDs for ECS service | `list(string)` | n/a | Yes |
| public_subnet_ids | Public subnet IDs for ALB | `list(string)` | `[]` | No |
| internal_alb | Whether the ALB is internal | `bool` | `true` | No |
| container_port | Port the container listens on | `number` | `8080` | No |
| container_image | Docker image for the container | `string` | `"public.ecr.aws/nginx/nginx:latest"` | No |
| container_name | Name of the container | `string` | `"app"` | No |
| container_cpu | CPU units for the container | `number` | `256` | No |
| container_memory | Memory (MB) for the container | `number` | `512` | No |
| task_cpu | CPU units for the task | `number` | `256` | No |
| task_memory | Memory (MB) for the task | `number` | `512` | No |
| desired_count | Desired number of running tasks | `number` | `2` | No |
| min_capacity | Min tasks for auto-scaling | `number` | `1` | No |
| max_capacity | Max tasks for auto-scaling | `number` | `10` | No |
| cpu_target_value | Target CPU utilization for scaling | `number` | `70` | No |
| memory_target_value | Target memory utilization for scaling | `number` | `70` | No |
| health_check_path | Health check path | `string` | `"/"` | No |
| log_retention_in_days | CloudWatch log retention | `number` | `30` | No |
| environment_variables | Environment variables for the container | `list(object)` | `[]` | No |
| tags | Additional tags | `map(string)` | `{}` | No |

## Outputs

| Name | Description |
|------|-------------|
| cluster_id | The ID/ARN of the ECS cluster |
| cluster_arn | The ARN of the ECS cluster |
| cluster_name | The name of the ECS cluster |
| service_id | The ID/ARN of the ECS service |
| service_name | The name of the ECS service |
| task_definition_arn | The ARN of the task definition |
| alb_arn | The ARN of the ALB |
| alb_dns_name | The DNS name of the ALB |
| alb_zone_id | The zone ID of the ALB |
| target_group_arn | The ARN of the target group |
| listener_arn | The ARN of the ALB listener |
| cloudwatch_log_group_name | The CloudWatch log group name |
| execution_role_arn | The ARN of the ECS execution role |
| task_role_arn | The ARN of the ECS task role |
| security_group_alb_id | Security group ID for the ALB |
| security_group_task_id | Security group ID for the ECS tasks |
