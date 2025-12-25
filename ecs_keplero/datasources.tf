data "aws_s3_bucket" "keplero_root_bucket" {
  bucket = var.keplero_root_bucket_name
}

data "aws_secretsmanager_secret" "keplero_secret" {
  arn = var.keplero_secret_arn
}