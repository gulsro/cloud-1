terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

# SEE AWS argument reference on registry.terraform.io/providers/hashicorp/aws/latest/docs

provider "aws" {
  region = var.region
}

# data reads existing info; it doesnt create anything.
data "aws_ami" "ubuntu" {
  most_recent = true
  owners      = ["099720109477"] # Canonicals aws account id

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"]
  }
  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}


# RESOURCES are the 'things' that we ll create
resource "aws_key_pair" "deployer" {
  key_name   = var.key_name
  public_key = file(var.public_key_path)
}

# A virtual security wall in AWS, different than ufw (work together): only 22 / 80 / 443 inbound
resource "aws_security_group" "cloud1" {
  name        = "cloud1-sg"
  description = "Allow SSH, HTTP, HTTPS"
  # for this scope we use AWS default VPC, so no need to add vpc_id

  ingress {
    description = "SSH"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = [var.ssh_cidr] # opt param/ ideally your own IP, not the whole internet
  }
  ingress {
    description = "HTTP"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
  ingress {
    description = "HTTPS"
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
  egress {
    description = "All outbound"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

# --- The EC2 instance(s) ---
# count = var.instance_count -> 1 makes one server, 2 makes two (parallel deploy requirement)
resource "aws_instance" "cloud1" {
  count                  = var.instance_count
  ami                    = data.aws_ami.ubuntu.id
  instance_type          = var.instance_type
  key_name               = aws_key_pair.deployer.key_name
  vpc_security_group_ids = [aws_security_group.cloud1.id]

  tags = {
    Name = "cloud1-${count.index}" # cloud1-0, cloud1-1, ...
  }
}

# --- Elastic IP per instance: stable public IP that survives stop/start ---
resource "aws_eip" "cloud1" {
  count    = var.instance_count
  instance = aws_instance.cloud1[count.index].id
  domain   = "vpc"
}
