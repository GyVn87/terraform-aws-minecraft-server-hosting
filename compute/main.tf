module "ec2_instance" {
  source = "./modules/ec2-instance"

  server_jar_url = var.server_jar_url
  s3_bucket_arn = var.s3_bucket_arn

  vpc_id         = module.network.vpc_id
  subnet_id      = module.network.public_subnet_id
  instance_type  = var.ec2_instance_type
  volume_size    = var.ec2_volume_size
  market_type    = var.market_type
}

module "network" {
  source = "./modules/network"
}