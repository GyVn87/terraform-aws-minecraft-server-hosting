output "public_ip" {
  description = "The public IPV4 address where you can use to connect to the server"
  value       = module.ec2_instance.public_ip
}

output "instance_id" {
  description = "The Id of the EC2 instance"
  value       = module.ec2_instance.instance_id
}