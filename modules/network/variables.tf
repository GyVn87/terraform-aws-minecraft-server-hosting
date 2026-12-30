variable "cidr_block" {
  description = "The CIDR block of the VPC (the network bits should not be greater than 16)"
  type        = string
  default     = "10.10.0.0/16"
}