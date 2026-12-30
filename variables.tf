variable "server_jar_url" {
  description = "The URL where the server.jar file can be downloaded"
  type        = string
}

variable "hosting_region" {
  description = "The region where the server will be hosted"
  type        = string
  default     = "ap-southeast-1" # Singapore
}

variable "ec2_volume_size" {
  description = "The storage size of the server (should be at least 12 GB)"
  type        = number
  default     = 12
}

variable "ec2_instance_type" {
  description = "EC2 instance type to host the server"
  type        = string
  default     = "t4g.medium"
}

variable "vpc_cidr_block" {
  description = "The CIDR block of the VPC (the network bits should not be greater than 16)"
  type        = string
  default     = "10.10.0.0/16"
}