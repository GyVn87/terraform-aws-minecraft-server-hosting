variable "server_jar_url" {
  description = "The URL where the server.jar file can be downloaded"
  type        = string
}

variable "vpc_id" {
  description = "The VPC Id containing the server"
  type        = string
}

variable "subnet_id" {
  description = "The subnet where the server will be hosted"
  type        = string
}

variable "s3_bucket_arn" {
  description = "The ARN of the bucket which the EC2 instance can access to"
  type        = string
}

variable "market_type" {
  description = "Decides whether or not to use spot instance"
  type        = string
  default     = "on-demand"

  validation {
    condition     = contains(["spot", "on-demand"], var.market_type)
    error_message = "Varible 'market-type' only accepts: 'spot' or 'on-demand'"
  }
}

variable "server_port" {
  description = "The port where players can access your server"
  type        = number
  default     = 25565
}

variable "volume_size" {
  description = "The storage size of the server (GB)"
  type        = number
  default     = 8

  validation {
    condition     = var.volume_size >= 8
    error_message = "volume_size should be equal to or greater than 8GB"
  }
}

variable "instance_type" {
  description = "EC2 instance type to host the server"
  type        = string
  default     = "t4g.medium"
}