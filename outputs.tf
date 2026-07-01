output "alb_dns_name" {
  description = "Application Load Balancer DNS Name"
  value       = aws_lb.web_alb.dns_name
}

output "alb_arn" {
  description = "Application Load Balancer ARN"
  value       = aws_lb.web_alb.arn
}

output "autoscaling_group_name" {
  description = "Auto Scaling Group Name"
  value       = aws_autoscaling_group.web_asg.name
}