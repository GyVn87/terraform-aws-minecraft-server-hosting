variable "vpc_id" {
  description = "The VPC Id containing the server"
  type        = string
}

variable "subnet_id" {
  description = "The subnet where the server will be hosted"
  type        = string
}

variable "server_jar_url" {
  description = "The URL where the server.jar file can be downloaded"
  type        = string
}

variable "server_port" {
  description = "The port where players can access your server"
  type        = number
  default     = 25565
}

variable "volume_size" {
  description = "The storage size of the server (should be at least 12 GB)"
  type        = number
  default     = 12
}

variable "instance_type" {
  description = "EC2 instance type to host the server"
  type        = string
  default     = "t4g.medium"
}