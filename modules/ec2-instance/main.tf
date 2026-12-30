resource "aws_instance" "server" {
  instance_type = var.instance_type
  ami           = data.aws_ami.ubuntu_server.id
  subnet_id     = var.subnet_id
  user_data = templatefile("${path.module}/templates/user_data.tftpl", {
    server_jar_url = var.server_jar_url
  })

  root_block_device {
    volume_size = var.volume_size
    volume_type = "gp3"
  }
}

data "aws_ami" "ubuntu_server" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-arm64-server-*"]
  }

  filter {
    name   = "architecture"
    values = ["arm64"]
  }
}

resource "aws_security_group" "server" {
  name   = "server-hosting-sg"
  vpc_id = var.vpc_id
}

resource "aws_vpc_security_group_ingress_rule" "allow_public_tcp" {
  security_group_id = aws_security_group.server.id

  cidr_ipv4   = "0.0.0.0/0"
  ip_protocol = "tcp"
  from_port   = var.server_port
  to_port     = var.server_port
}

resource "aws_vpc_security_group_egress_rule" "allow_internet_https" {
  security_group_id = aws_security_group.server.id

  cidr_ipv4   = "0.0.0.0/0"
  ip_protocol = "tcp"
  from_port   = 443
  to_port     = 443
}