terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

locals {
  Name = var.name_for_all_objects
}

resource "aws_vpc" "terrPractice4" {
  cidr_block = var.vpc_cidr_block

  tags = {
    Name = local.Name
  }
}

resource "aws_subnet" "terrPractice4" {
  vpc_id            = aws_vpc.terrPractice4.id
  availability_zone = var.subnet_az
  cidr_block        = var.subnet_cidr


  tags = {
    Name = local.Name
  }
}

resource "aws_internet_gateway" "terrPractice4" {
  region = "eu-central-1"
  vpc_id = aws_vpc.terrPractice4.id

  tags = {
    Name = local.Name
  }
}

resource "aws_route_table" "terrPractice4" {
  vpc_id = aws_vpc.terrPractice4.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.terrPractice4.id
  }
}

resource "aws_route_table_association" "terrPractice4" {
  route_table_id = aws_route_table.terrPractice4.id
  subnet_id      = aws_subnet.terrPractice4.id
}
