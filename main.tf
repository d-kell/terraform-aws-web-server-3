terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {}

module "web" {
  source = "./modules/web"
  vpc_id  = aws_vpc.main.id
}

resource "aws_vpc" "main" {
  cidr_block = var.vpc_cidr_block

  tags = {
    Name = "main-3"
  }
}

resource "aws_subnet" "subnets" {
  for_each = var.vpc_subnets

  vpc_id                  = aws_vpc.main.id
  cidr_block              = each.value.cidr_block
  availability_zone       = each.value.availability_zone
  map_public_ip_on_launch = each.value.public

  tags = {
    Name = each.key
  }
}

resource "aws_internet_gateway" "igw" {
  tags = {
    Name = "main"
  }
}

resource "aws_internet_gateway_attachment" "igw_attach" {
  vpc_id              = aws_vpc.main.id
  internet_gateway_id = aws_internet_gateway.igw.id
}

resource "aws_route_table" "public" {
  vpc_id = aws_vpc.main.id
}

resource "aws_route" "public" {
  route_table_id         = aws_route_table.public.id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id             = aws_internet_gateway.igw.id
}

resource "aws_route_table_association" "public" {
  for_each = var.vpc_subnets

  subnet_id      = aws_subnet.subnets[each.key].id
  route_table_id = aws_route_table.public.id
}

resource "random_string" "instance_suffix" {
  for_each = var.instance_names

  length  = 5
  special = false
  upper   = false
}

data "aws_ami" "amzn-linux-2023-ami" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-2023.*-x86_64"]
  }
}

locals {
  lookup_subnet_key_by_az = {
    for k, v in var.vpc_subnets : v.availability_zone => k
  }
}

resource "aws_network_interface" "eni" {
  for_each = var.instance_names

  security_groups = [module.web.security_group_id]
  subnet_id       = aws_subnet.subnets[lookup(local.lookup_subnet_key_by_az, each.value.availability_zone)].id
  tags = {
    Name = "${each.key}-${random_string.instance_suffix[each.key].result}-eni"
  }
}

locals {
  user_data = templatefile("${path.cwd}/user_data.tftpl", {
    packages = [
      {
        name        = "nginx"
        version_cmd = "nginx -v"
      },
      {
        name        = "python3"
        version_cmd = "python3 -V"
      },
      {
        name        = "python3-pip"
        version_cmd = "pip3 -V"
      }
    ]
  })
}

resource "aws_instance" "ec2" {
  for_each = var.instance_names

  ami           = data.aws_ami.amzn-linux-2023-ami.id
  instance_type = "t2.micro"

  availability_zone = each.value.availability_zone

  user_data = local.user_data

  network_interface {
    device_index         = 0
    network_interface_id = aws_network_interface.eni[each.key].id

  }

  tags = {
    Name        = "${each.key}-${random_string.instance_suffix[each.key].result}"
    Environment = each.value.environment
  }
}