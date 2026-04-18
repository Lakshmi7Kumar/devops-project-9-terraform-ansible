output "ec2_puvlic_ip" {
  description = "Public IP of EC2 instance"
  value       = aws_instance.app.public_ip
}

output "ssh_command" {
  value = "ssh -i ~/.ssh/${var.key_name} ec2-user@${aws_instance.app.public_ip}"
}

output "app_url" {
  value = "http://${aws_instance.app.public_ip}"
}
