resource "aws_security_group" "allow_http_ssh" {
  name   = "allow-http-ssh"
  vpc_id = var.vpc_id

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
    from_port = 0
    to_port   = 0
    protocol  = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_instance" "apps" {
  for_each = var.instances_config

  ami                    = each.value.ami
  instance_type          = each.value.type
  subnet_id              = var.subnet_map_ids[each.value.subnet_key]
  vpc_security_group_ids = [aws_security_group.allow_http_ssh.id]
  key_name               = "my-key"

  tags = { Name = each.key }
}