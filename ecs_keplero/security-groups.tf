resource "aws_security_group" "keplero_microservices_sg" {
  name_prefix = "keplero_microservices_sg_"
  vpc_id      = var.dmf_vpc_id

  egress {
    protocol    = "-1"
    from_port   = 0
    to_port     = 0
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "keplero_microservices_sg"
  }
}

