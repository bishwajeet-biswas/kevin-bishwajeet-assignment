resource "aws_vpc" "main" {
  cidr_block       = "192.168.0.0/16"
  instance_tenancy = "default"

  tags = {
    Name = "my-vpc"
    env = "POC"
  }
}


resource "aws_subnet" "public-1" {
  vpc_id     = aws_vpc.main.id
  cidr_block = "192.168.0.0/24"
  availability_zone = "us-east-2a"
}

resource "aws_subnet" "public-2" {
  vpc_id     = aws_vpc.main.id
  cidr_block = "192.168.30.0/24"
  availability_zone = "us-east-2b"
}

resource "aws_subnet" "private-1" {
  vpc_id     = aws_vpc.main.id
  cidr_block = "192.168.50.0/24"
  availability_zone = "us-east-2a"
}
resource "aws_subnet" "private-2" {
  vpc_id     = aws_vpc.main.id
  cidr_block = "192.168.90.0/24"
  availability_zone = "us-east-2b"
}


# resource "aws_security_group" "sg-webserver" {
#     vpc_id              = aws_vpc.main.id
#     name                = "webserver"
#     description         = "Security Group for Web Servers"

#     dynamic "ingress" {
#         for_each = var.inbound_ports
#         content {
#             from_port   = ingress.value
#             to_port     = ingress.value
#             protocol    = "tcp"
#             cidr_blocks = [ aws_vpc.main.cidr_block ]
#         }
#     }

#     dynamic "egress" {
#         for_each = var.outbound_ports
#         content {
#             from_port   = egress.value
#             to_port     = egress.value
#             protocol    = "tcp"
#             cidr_blocks = [ aws_vpc.main.cidr_block ]
#         }
#     }
# }


module "vote_service_sg" {
  source = "terraform-aws-modules/security-group/aws"

  name        = "user-service"
  description = "Security group for user-service with custom ports open within VPC, and PostgreSQL publicly open"
  vpc_id      = "vpc-12345678"

  ingress_cidr_blocks      = ["10.10.0.0/16"]
  ingress_rules            = ["https-443-tcp"]
  ingress_with_cidr_blocks = [
    {
      from_port   = 8080
      to_port     = 8090
      protocol    = "tcp"
      description = "User-service ports"
      cidr_blocks = "10.10.0.0/16"
    },
    {
      rule        = "postgresql-tcp"
      cidr_blocks = "0.0.0.0/0"
    },
  ]
}
