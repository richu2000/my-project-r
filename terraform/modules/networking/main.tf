######################################
# VPC
######################################

resource "aws_vpc" "main" {

  cidr_block = var.vpc_cidr

  tags = {
    Name = "sre-playground-vpc"
  }
}

######################################
# Internet Gateway
######################################

resource "aws_internet_gateway" "igw" {

  vpc_id = aws_vpc.main.id

  tags = {
    Name = "sre-playground-igw"
  }
}

######################################
# Public Subnet
######################################

resource "aws_subnet" "public" {

  vpc_id                  = aws_vpc.main.id
  cidr_block              = var.public_subnet_cidr
  map_public_ip_on_launch = true

  tags = {
    Name = "sre-playground-public-subnet"
  }
}

######################################
# Route Table
######################################

resource "aws_route_table" "public" {

  vpc_id = aws_vpc.main.id

  route {

    cidr_block = "0.0.0.0/0"

    gateway_id = aws_internet_gateway.igw.id
  }

  tags = {
    Name = "sre-playground-public-rt"
  }
}

######################################
# Route Table Association
######################################

resource "aws_route_table_association" "public" {

  subnet_id      = aws_subnet.public.id
  route_table_id = aws_route_table.public.id
}

######################################
# Security Group
######################################

resource "aws_security_group" "app_sg" {

  name        = "sre-playground-sg"
  description = "Security Group for EC2"
  vpc_id      = aws_vpc.main.id

  #################################
  # SSH
  #################################

  ingress {

    description = "SSH"

    from_port = 22
    to_port   = 22

    protocol = "tcp"

    cidr_blocks = ["0.0.0.0/0"]
  }

  #################################
  # FastAPI
  #################################

  ingress {

    description = "Application"

    from_port = 8000
    to_port   = 8000

    protocol = "tcp"

    cidr_blocks = ["0.0.0.0/0"]
  }

  #################################
  # Kubernetes API (optional)
  #################################

  ingress {

    description = "Kubernetes API"

    from_port = 6443
    to_port   = 6443

    protocol = "tcp"

    cidr_blocks = ["0.0.0.0/0"]
  }

  #################################
  # Egress
  #################################

  egress {

    from_port = 0
    to_port   = 0

    protocol = "-1"

    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "sre-playground-sg"
  }
}