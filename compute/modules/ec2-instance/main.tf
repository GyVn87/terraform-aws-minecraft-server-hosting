locals {
  script_dir_path = "/usr/local/bin"
  server_dir_path   = "/opt/minecraft"

  mc_server_service = templatefile("${path.module}/templates/mc_server.service.tftpl", {
    var_working_directory = local.server_dir_path
    var_start_script_path = local.script_dir_path
  })

  restore_script = templatefile("${path.module}/templates/restore.sh.tftpl", {})

  start_script = templatefile("${path.module}/templates/start.sh.tftpl", {})
}

##### EC2 Instance
resource "aws_instance" "server" {
  instance_type               = var.instance_type
  ami                         = data.aws_ami.ubuntu_server.id
  subnet_id                   = var.subnet_id
  vpc_security_group_ids      = [aws_security_group.server.id]
  associate_public_ip_address = true
  iam_instance_profile        = aws_iam_instance_profile.this.name
  user_data = templatefile("${path.module}/templates/user_data.sh.tftpl", {
    var_server_jar_url    = var.server_jar_url
    var_script_dir_path = local.script_dir_path
    var_server_dir_path   = local.server_dir_path

    var_mc_server_service = local.mc_server_service
    var_restore_script = local.restore_script
    var_start_script      = local.start_script
  })

  root_block_device {
    volume_size = var.volume_size
    volume_type = "gp3"
  }

  dynamic "instance_market_options" {
    for_each = var.market_type == "spot" ? [1] : []
    content {
      market_type = "spot"
      spot_options {
        spot_instance_type = "one-time"
      }
    }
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

##### Security group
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

resource "aws_vpc_security_group_egress_rule" "allow_internet_http" {
  security_group_id = aws_security_group.server.id

  cidr_ipv4   = "0.0.0.0/0"
  ip_protocol = "tcp"
  from_port   = 80
  to_port     = 80
}

##### IAM Role
resource "aws_iam_instance_profile" "this" {
  name = "Server-Hosting-IAM-Profile"
  role = aws_iam_role.server.name
}

resource "aws_iam_role" "server" {
  name               = "Server-Hosting-IAM-Role"
  assume_role_policy = data.aws_iam_policy_document.assume_role.json
}

data "aws_iam_policy_document" "assume_role" {
  statement {
    actions = ["sts:AssumeRole"]

    principals {
      type        = "Service"
      identifiers = ["ec2.amazonaws.com"]
    }
  }
}

resource "aws_iam_policy_attachment" "ssm_core" {
  name       = "ec2-ssm-core"
  roles      = [aws_iam_role.server.name]
  policy_arn = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
}

resource "aws_iam_policy_attachment" "access_s3_bucket" {
  name       = "access-s3-bucket"
  roles      = [aws_iam_role.server.name]
  policy_arn = aws_iam_policy.access_s3_bucket.arn
}

resource "aws_iam_policy" "access_s3_bucket" {
  name   = "access-s3-bucket"
  policy = data.aws_iam_policy_document.access_s3_bucket.json
}

data "aws_iam_policy_document" "access_s3_bucket" {
  statement {
    actions = [
      "s3:GetObject",
      "s3:PutObject",
      "s3:DeleteObject"
    ]

    resources = [
      "${var.s3_bucket_arn}/*"
    ]
  }
}