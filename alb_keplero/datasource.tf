#### S3 KEPLERO Root Bucket Datasource
data "aws_s3_bucket" "keplero_root_bucket" {
  bucket = var.keplero_root_bucket_name
}
