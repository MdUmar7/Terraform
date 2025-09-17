output "instance_ip_address" {
  description = "The public IP address of the EC2 instance"
  #value       = aws_instance.example.public_ip   # here i neet more then one ip address
  value       = aws_instance.example[*].public_ip

}

output "instance_count" {
  description = "The number of EC2 instances created"
  value       = var.instance_count  
}