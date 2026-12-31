module "ec2_instance" {
  source = "./modules/ec2-instance"

  server_jar_url = var.server_jar_url
  market_type    = var.market_type
  vpc_id         = module.network.vpc_id
  s3_bucket_arn  = module.s3_bucket.arn
  subnet_id      = module.network.public_subnet_id
  instance_type  = var.ec2_instance_type
  volume_size    = var.ec2_volume_size
}

module "network" {
  source = "./modules/network"

  cidr_block = var.vpc_cidr_block
}

module "s3_bucket" {
  source = "./modules/s3-bucket"
}