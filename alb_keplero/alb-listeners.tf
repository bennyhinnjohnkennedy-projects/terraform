resource "aws_lb_listener" "default_listener" {
  load_balancer_arn = aws_lb.alb_keplero.arn
  port              = 443
  protocol          = "HTTPS"
  certificate_arn   = aws_acm_certificate.keplero_alb_acm.arn
  ssl_policy        = "ELBSecurityPolicy-TLS13-1-2-Ext2-2021-06"

  default_action {
    type = "fixed-response"
    fixed_response {
      content_type = "application/json"
      message_body = jsonencode({ "description" = "no rule" })
      status_code  = "404"
    }
  }
}
