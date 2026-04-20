locals {
  instance_type = terraform.workspace == "prod" ? var.instance_type_prod : var.instance_type_dev
}

resource "aws_security_group" "vault_sg" {
  name        = "vault-sg-${terraform.workspace}"
  description = "Vault security group for ${terraform.workspace}"

  ingress {
    description = "SSH"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "Vault UI"
    from_port   = 8200
    to_port     = 8200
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
    Name        = "vault-sg-${terraform.workspace}"
    Environment = terraform.workspace
  }
}

resource "aws_instance" "vault_server" {
  ami                    = "ami-090ef0fd6549bfb96"
  instance_type          = local.instance_type
  key_name               = var.key_name
  vpc_security_group_ids = [aws_security_group.vault_sg.id]

  user_data = file("Userdata.sh")

  tags = {
    Name        = "vault-${terraform.workspace}"
    Environment = terraform.workspace
  }
}