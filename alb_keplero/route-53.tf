data "aws_route53_zone" "dmf-private-route53-zone" {
  name         = "dmf.prod.sky.aws"
  private_zone = true
}

resource "aws_route53_record" "alb_dmf_record" {
  zone_id = data.aws_route53_zone.dmf-private-route53-zone.zone_id
  name    = "keplero.${data.aws_route53_zone.dmf-private-route53-zone.name}"
  type    = "A"

  alias {
    name                   = aws_lb.alb_keplero.dns_name
    zone_id                = aws_lb.alb_keplero.zone_id
    evaluate_target_health = true
  }

  depends_on = [
    aws_lb.alb_keplero
  ]
}
