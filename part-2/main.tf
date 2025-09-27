terraform {
  required_providers {
    aws = {
        source = "hashicorp/aws"
        version = "~>4.0"
    }
  }
}

provider "aws" {
  region = "ap-south-1"
  access_key = var.access_key
  secret_key = var.secret_key
}

resource "aws_security_group" "flask_express_be" {
  name        = "flask-express-be"
  description = "Allow SSH, Flask, and Express"

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 5000
    to_port     = 5000
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_security_group" "flask_express_fe" {
  name        = "flask-express-fe"
  description = "Allow SSH, Flask, and Express"

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 3000
    to_port     = 3000
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_instance" "vert-backend" {
  ami = "ami-02d26659fd82cf299"
  instance_type = "t3.micro"
  security_groups = [aws_security_group.flask_express_be.name]
  key_name      = "vert-backend"

  user_data = file("user_data_backend.sh")
}

resource "aws_instance" "vert-frontend" {
  ami = "ami-02d26659fd82cf299"
  instance_type = "t3.micro"
  security_groups = [aws_security_group.flask_express_fe.name]
  key_name      = "vert-frontend"

  user_data = file("user_data_frontend.sh")
}
