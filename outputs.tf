output "cluster_id" {
  description = "The ID/ARN of the ECS cluster"
  value       = aws_ecs_cluster.this.id
}

output "cluster_arn" {
  description = "The ARN of the ECS cluster"
  value       = aws_ecs_cluster.this.arn
}

output "cluster_name" {
  description = "The name of the ECS cluster"
  value       = aws_ecs_cluster.this.name
}

output "service_id" {
  description = "The ID/ARN of the ECS service"
  value       = aws_ecs_service.this.id
}

output "service_name" {
  description = "The name of the ECS service"
  value       = aws_ecs_service.this.name
}

output "task_definition_arn" {
  description = "The ARN of the task definition"
  value       = aws_ecs_task_definition.this.arn
}

output "alb_arn" {
  description = "The ARN of the ALB"
  value       = aws_lb.this.arn
}

output "alb_dns_name" {
  description = "The DNS name of the ALB"
  value       = aws_lb.this.dns_name
}

output "alb_zone_id" {
  description = "The zone ID of the ALB"
  value       = aws_lb.this.zone_id
}

output "target_group_arn" {
  description = "The ARN of the target group"
  value       = aws_lb_target_group.this.arn
}

output "listener_arn" {
  description = "The ARN of the ALB listener"
  value       = aws_lb_listener.http.arn
}

output "cloudwatch_log_group_name" {
  description = "The CloudWatch log group name"
  value       = aws_cloudwatch_log_group.this.name
}

output "execution_role_arn" {
  description = "The ARN of the ECS execution role"
  value       = aws_iam_role.execution.arn
}

output "task_role_arn" {
  description = "The ARN of the ECS task role"
  value       = aws_iam_role.task.arn
}

output "security_group_alb_id" {
  description = "Security group ID for the ALB"
  value       = aws_security_group.alb.id
}

output "security_group_task_id" {
  description = "Security group ID for the ECS tasks"
  value       = aws_security_group.task.id
}
