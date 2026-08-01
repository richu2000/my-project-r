######################################
# Latest Amazon Linux AMI
######################################

data "aws_ami" "amazon_linux" {

  most_recent = true

  owners = ["amazon"]

  filter {

    name = "name"

    values = ["al2023-ami-*-x86_64"]
  }

  filter {

    name = "virtualization-type"

    values = ["hvm"]
  }
}

######################################
# SSH Key Pair
######################################

resource "aws_key_pair" "sre_key" {

  key_name = "sre-playground-key"

  public_key = file("~/.ssh/sre-playground-key.pub")
}

######################################
# EC2 Instance
######################################

resource "aws_instance" "app" {

  ami = data.aws_ami.amazon_linux.id

  instance_type = "t3.micro"

  subnet_id = var.subnet_id

  vpc_security_group_ids = [
    var.security_group_id
  ]

  key_name = aws_key_pair.sre_key.key_name

  associate_public_ip_address = true

  user_data = file("${path.module}/../../user-data.sh")

  tags = {
    Name = "sre-playground-ec2"
  }
}