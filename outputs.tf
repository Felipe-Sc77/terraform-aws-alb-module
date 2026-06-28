output "alb_arn" {
  description = "ARN del Application Load Balancer."
  value       = aws_lb.this.arn
}

output "alb_arn_suffix" {
  description = "ARN suffix del ALB, util para metricas de CloudWatch."
  value       = aws_lb.this.arn_suffix
}

output "alb_dns_name" {
  description = "DNS publico del ALB."
  value       = aws_lb.this.dns_name
}

output "alb_zone_id" {
  description = "Zone ID del ALB."
  value       = aws_lb.this.zone_id
}

output "alb_sg_id" {
  description = "ID del Security Group del ALB."
  value       = aws_security_group.alb.id
}

output "target_group_arn" {
  description = "ARN del Target Group."
  value       = aws_lb_target_group.app.arn
}

output "target_group_arn_suffix" {
  description = "ARN suffix del Target Group, util para metricas de CloudWatch."
  value       = aws_lb_target_group.app.arn_suffix
}

output "target_group_name" {
  description = "Nombre del Target Group."
  value       = aws_lb_target_group.app.name
}

output "listener_arn" {
  description = "ARN del listener HTTP."
  value       = aws_lb_listener.http.arn
}
