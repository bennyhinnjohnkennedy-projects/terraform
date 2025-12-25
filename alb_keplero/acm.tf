data "local_file" "private_key" {
  filename = "${path.module}/certs/private.pem"
}

data "local_file" "public_key" {
  filename = "${path.module}/certs/public.pem"
}

data "local_file" "chain" {
  filename = "${path.module}/certs/chain.pem"
}

resource "aws_acm_certificate" "keplero_alb_acm" {
  private_key       = data.local_file.private_key.content
  certificate_body  = data.local_file.public_key.content
  certificate_chain = data.local_file.chain.content
}
