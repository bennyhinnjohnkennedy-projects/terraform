resource "aws_security_group" "keplero_alb_sg" {
  name_prefix = "keplero_alb_sg_"
  vpc_id      = var.dmf_vpc_id

  ingress {
    protocol    = "tcp"
    from_port   = 443
    to_port     = 443
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    protocol    = "-1"
    from_port   = 0
    to_port     = 0
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "keplero_alb_sg"
  }
}
