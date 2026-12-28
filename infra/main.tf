terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}


provider "aws" {
  region = "eu-central-1"
}

# s3 backend
terraform {
  backend "s3" {
    bucket       = "terraform-practice4-backend-k7m4"
    key          = "terrPractice4/terraform.tfstate"
    region       = "eu-central-1"
    use_lockfile = true
  }
}


module "network" {
  source               = "./modules/network"
  vpc_cidr_block       = "10.80.0.0/16"
  subnet_az            = "eu-central-1b"
  name_for_all_objects = var.name_for_all_objects
  subnet_cidr          = "10.80.1.0/24"
}


resource "aws_instance" "terrPractice4" {

  ami                         = "ami-05ec25de053889c42"
  instance_type               = "t3.micro"
  associate_public_ip_address = true
  key_name                    = aws_key_pair.ssh_connect.key_name
  subnet_id                   = module.network.subnet_id
  vpc_security_group_ids      = [aws_security_group.terrPractice4.id]
  iam_instance_profile        = "terrPractice4-ec2-ssm"

  tags = {
    Name = var.name_for_all_objects
  }
}

resource "aws_security_group" "terrPractice4" {
  name   = "SG for instance"
  vpc_id = module.network.vpc_id

  tags = {
    Name = var.name_for_all_objects
  }
}

resource "aws_vpc_security_group_ingress_rule" "sshConnection" {
  security_group_id = aws_security_group.terrPractice4.id

  cidr_ipv4   = "193.165.96.8/32"
  from_port   = 22
  ip_protocol = "tcp"
  to_port     = 22
}

resource "aws_vpc_security_group_ingress_rule" "internetTraffic" {
  security_group_id = aws_security_group.terrPractice4.id

  cidr_ipv4   = "0.0.0.0/0"
  from_port   = 80
  ip_protocol = "tcp"
  to_port     = 80
}

resource "aws_vpc_security_group_egress_rule" "internetTraffic" {
  security_group_id = aws_security_group.terrPractice4.id

  cidr_ipv4   = "0.0.0.0/0"
  from_port   = 443
  ip_protocol = "tcp"
  to_port     = 443
}

resource "aws_vpc_security_group_egress_rule" "internetTraffic2" {
  security_group_id = aws_security_group.terrPractice4.id

  cidr_ipv4   = "0.0.0.0/0"
  from_port   = 80
  ip_protocol = "tcp"
  to_port     = 80
}

resource "aws_key_pair" "ssh_connect" {
  key_name   = "ssh-key"
  public_key = file("../id_ed25519.pub")
}