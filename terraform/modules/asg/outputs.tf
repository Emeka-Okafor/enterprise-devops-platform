output "autoscaling_group_id" {
  description = "ID of the Auto Scaling Group"
  value       = aws_autoscaling_group.main.id
}

output "autoscaling_group_name" {
  description = "Name of the Auto Scaling Group"
  value       = aws_autoscaling_group.main.name
}

output "launch_template_id" {
  description = "ID of the EC2 Launch Template"
  value       = aws_launch_template.main.id
}

output "launch_template_latest_version" {
  description = "Latest version of the EC2 Launch Template"
  value       = aws_launch_template.main.latest_version
}

output "instance_security_group_id" {
  description = "Security group ID attached to EC2 instances"
  value       = aws_security_group.instance.id
}
