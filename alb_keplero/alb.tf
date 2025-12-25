#### KEPLERO LOAD BALANCER
resource "aws_lb" "alb_keplero" {
  name                             = var.keplero_load_balancer_name
  internal                         = true
  load_balancer_type               = "application"
  subnets                          = tolist([data.aws_subnet.private_subnet_AZ1.id, data.aws_subnet.private_subnet_AZ2.id])
  security_groups                  = [aws_security_group.keplero_alb_sg.id]
  enable_cross_zone_load_balancing = true

  access_logs {
    bucket  = data.aws_s3_bucket.keplero_root_bucket.bucket
    enabled = true
  }
}
