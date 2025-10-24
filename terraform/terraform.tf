provider "aws" {
  region = "us-east-2"
}

variable "key_name" {
  default = "demo-key-87"  # Replace with your actual key name
}

resource "aws_security_group" "web_sg" {
  name        = "web_sg"
  description = "Allow SSH and HTTP"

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

 lifecycle {
    ignore_changes = [tags]
  }

}


resource "aws_instance" "web" {
  ami                    = "ami-0c55b159cbfafe1f0"  # Amazon Linux 2
  instance_type          = "t2.micro"
  key_name               = var.key_name
  vpc_security_group_ids = [aws_security_group.web_sg.id]

 lifecycle {
    ignore_changes = [tags]
  }


}

resource "aws_instance" "web2" {
  ami                    = "ami-0c55b159cbfafe1f0"  # Amazon Linux 2
  instance_type          = "t2.micro"
  key_name               = var.key_name
  vpc_security_group_ids = [aws_security_group.web_sg.id]


 lifecycle {
    ignore_changes = [tags]
  }


}

resource "aws_s3_bucket" "data_bucket" {
  bucket = "infra-automation-data-${random_id.bucket_id.hex}"

 lifecycle {
    ignore_changes = [tags]
  }


}

resource "random_id" "bucket_id" {
  byte_length = 4
}


output "instance_ips" {
  value = [
    aws_instance.web.public_ip,
    aws_instance.web2.public_ip
  ]
}