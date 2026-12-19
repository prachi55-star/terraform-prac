
data "aws_vpc" "default_vpc" {
  default = true
}

resource "aws_s3_bucket" "s3" {
  bucket = "bucket-terraform-2024"

  tags = {
    Name = "bucket-terraform-2024"
  }
}

resource "aws_security_group" "sg" {
  name        = "sg-terraform-2024"
  description = "sg-terraform-2024"
  vpc_id      = data.aws_vpc.default_vpc.id

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "sg-terraform-2024"
  }
}

resource "aws_instance" "ec2" {
  ami                    = "ami-01db8f4b2075bac3c"
  instance_type          = "t3.micro"
  key_name               = "new"
  vpc_security_group_ids = [aws_security_group.sg.id]

  user_data = file("${path.module}/userdata.sh")

  root_block_device {
    volume_size = 8
    volume_type = "gp3"
  }

  tags = {
    Name = "Myserver"
  }
}
