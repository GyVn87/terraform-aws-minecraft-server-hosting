variable "server_jar_url" {
  description = "The URL where the server.jar file can be downloaded"
  type        = string
}

variable "s3_bucket_arn" {
  description = "The ARN of the S3 bucket which the EC2 instance can access to"
  type = string
}

variable "hosting_region" {
  description = "The region where the server will be hosted"
  type        = string
  default     = "ap-southeast-1" # Singapore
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

variable "ec2_volume_size" {
  description = "The storage size of the server (GB)"
  type        = number
  default     = 8

  validation {
    condition     = var.ec2_volume_size >= 8
    error_message = "volume_size should be equal to or greater than 8GB"
  }
}

variable "ec2_instance_type" {
  description = "EC2 instance type to host the server"
  type        = string
  default     = "t4g.medium"
}