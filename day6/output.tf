output "vpc_id" {
  value       = aws_vpc.sample.id
  description = "The ID of the created VPC"
}

output "aws_instance_id" {
  value       = aws_instance.my_instance.id
  description = "The ID of the created EC2 instance"
} 