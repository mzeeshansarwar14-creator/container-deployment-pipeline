provider "aws" {
  region = "ap-south-1" # Mumbai region
}

# Security Group: Raste kholne ke liye (SSH, HTTP, aur Mongo Express)
resource "aws_security_group" "docker_sg" {
  name        = "docker_web_sg"
  description = "Allow SSH, HTTP, and Mongo Express"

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

  # mongo db unblocked port
  ingress {
    from_port   = 8081
    to_port     = 8081
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "Allow Mongo Express UI"
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

# EC2 Instance (Server)
resource "aws_instance" "docker_server" {
  ami           = "ami-05d2d839d4f73aafb" 
  instance_type = "t3.micro"              
  key_name      = "final-key"         

  vpc_security_group_ids = [aws_security_group.docker_sg.id]

  tags = {
    Name = "Docker-React-Server"
  }
}

output "server_ip" {
  value       = aws_instance.docker_server.public_ip
  description = "Ye hamare naye server ka IP hai"
}