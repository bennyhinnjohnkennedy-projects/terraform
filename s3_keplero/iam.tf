#### KEPLERO ROOT BUCKET
resource "aws_s3_bucket_lifecycle_configuration" "keplero_root_bucket_lifecycle" {
  bucket = aws_s3_bucket.sky_keplero_root_bucket.bucket
  rule {
    id     = "${var.keplero_alb_name}-access-log-rule"
    status = "Enabled"

    filter {
      prefix = "alb-access-logs/"
    }

    noncurrent_version_expiration {
      noncurrent_days = var.keplero_alb_log_expiration_days - 1
    }

    expiration {
      days = var.keplero_alb_log_expiration_days
    }
  }
}

data "aws_elb_service_account" "main" {}

data "aws_iam_policy_document" "keplero_alb_logs_bucket_policy_doc" {
  statement {
    sid       = "put"
    actions   = ["s3:PutObject"]
    resources = ["${aws_s3_bucket.sky_keplero_root_bucket.arn}/*"]
    principals {
      identifiers = [data.aws_elb_service_account.main.arn]
      type        = "AWS"
    }
  }
  statement {
    sid      = "AllowAppFlowAccess"
    actions = [
      "s3:ListBucket",
      "s3:GetObject",
      "s3:PutObject",
      "s3:AbortMultipartUpload",
      "s3:ListMultipartUploadParts",
      "s3:ListBucketMultipartUploads",
      "s3:GetBucketAcl",
      "s3:PutObjectAcl"
    ]
    resources = [
      "arn:aws:s3:::${var.keplero_root_bucket_name}",
      "arn:aws:s3:::${var.keplero_root_bucket_name}/*"
    ]
    principals {
      identifiers = ["appflow.amazonaws.com"]
      type    = "Service"
    }
  }
}

resource "aws_s3_bucket_policy" "keplero_alb_logs_bucket_policy" {
  bucket = aws_s3_bucket.sky_keplero_root_bucket.bucket
  policy = data.aws_iam_policy_document.keplero_alb_logs_bucket_policy_doc.json
}
