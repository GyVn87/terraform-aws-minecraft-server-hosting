output "vpc_id" {
  description = "The Id of the VPC"
  value       = aws_vpc.main.id
}

output "public_subnet_id" {
  description = "The Id of the public subnet"
  value       = aws_subnet.public.id
}