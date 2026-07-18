resource "aws_vpc" "vpc" {

  cidr_block = var.VPC_CIDR

  tags = {
    Name        = var.VPC
    Environmect = var.ENV
  }
}


resource "aws_subnet" "subnet" {
  vpc_id                  = aws_vpc.vpc.id
  cidr_block              = var.SUBNET_CIDR
  map_public_ip_on_launch = true

  tags = {
    Name        = var.SUBNET
    Enivornment = var.ENV

  }
}

resource "aws_security_group" "security_group" {
  vpc_id = aws_vpc.vpc.id
  name   = var.SECURITY_GROUP

  dynamic "ingress" {
    for_each = var.INGRESS_RULES

    content {
      from_port   = ingress.value.from_port
      to_port     = ingress.value.to_port
      protocol    = ingress.value.protocol
      cidr_blocks = ingress.value.cidr_blocks
    }
  }


  dynamic "egress" {
    for_each = var.EGRESS_RULES

    content {
      from_port   = egress.value.from_port
      to_port     = egress.value.to_port
      protocol    = egress.value.protocol
      cidr_blocks = egress.value.cidr_blocks
    }
  }

}


