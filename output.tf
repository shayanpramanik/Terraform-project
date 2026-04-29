output "instance_public_ip" {
  description = "Public IP of EC2"
  value       = aws_instance.my_ec2.public_ip
}
