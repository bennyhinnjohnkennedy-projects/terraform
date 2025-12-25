#####KEPLERO S3 Bucket
resource "aws_s3_bucket" "sky_keplero_root_bucket" {
  bucket        = var.keplero_root_bucket_name
  force_destroy = false
}

resource "aws_s3_bucket_versioning" "sky_keplero_root_bucket_versioning" {
  bucket = aws_s3_bucket.sky_keplero_root_bucket.id

  versioning_configuration {
    status = "Enabled"
  }
}

###### keplero S3 Bucket Folders
resource "aws_s3_object" "input_folder" {
  bucket       = aws_s3_bucket.sky_keplero_root_bucket.id
  key          = var.keplero_root_bucket_input_folder
  content_type = "application/x-directory"
}

resource "aws_s3_object" "error_folder" {
  bucket       = aws_s3_bucket.sky_keplero_root_bucket.id
  key          = var.keplero_root_bucket_error_folder
  content_type = "application/x-directory"
}

resource "aws_s3_object" "processed_folder" {
  bucket       = aws_s3_bucket.sky_keplero_root_bucket.id
  key          = var.keplero_root_bucket_processed_folder
  content_type = "application/x-directory"
}

###############################################
# KEPLERO S3 lifecycle policies #
###############################################

resource "aws_s3_bucket_lifecycle_configuration" "keplero_s3_lifecycle_policies" {
  bucket = aws_s3_bucket.sky_keplero_root_bucket.id

  rule {
    id     = "delete-keplero-input-files-after-30-days"
    status = "Enabled"
    filter {
      prefix = "massive-repricing/input-files/"
    }
    expiration {
      days = 30
    }
  }

  rule {
    id     = "delete-keplero-error-files-after-30-days"
    status = "Enabled"
    filter {
      prefix = "massive-repricing/error-files/"
    }
    expiration {
      days = 30
    }
  }

  rule {
    id     = "delete-keplero-processed-files-after-30-days"
    status = "Enabled"
    filter {
      prefix = "massive-repricing/processed-files/"
    }
    expiration {
      days = 30
    }
  }

}

###### Phoenix S3 Bucket Folders
resource "aws_s3_object" "phoenix_automation_appflow_contact_email_folder" {
  bucket       = aws_s3_bucket.sky_keplero_root_bucket.id
  key          = var.phoenix_automation_appflow_contact_email_folder
  content_type = "application/x-directory"
}
resource "aws_s3_object" "phoenix_automation_appflow_asset_activation_date_folder" {
  bucket       = aws_s3_bucket.sky_keplero_root_bucket.id
  key          = var.phoenix_automation_appflow_asset_activation_date_folder
  content_type = "application/x-directory"
}
resource "aws_s3_object" "phoenix_automation_appflow_contract_termination_reason_folder" {
  bucket       = aws_s3_bucket.sky_keplero_root_bucket.id
  key          = var.phoenix_automation_appflow_contract_termination_reason_folder
  content_type = "application/x-directory"
}
resource "aws_s3_object" "phoenix_automation_logs_contact_email_folder" {
  bucket       = aws_s3_bucket.sky_keplero_root_bucket.id
  key          = var.phoenix_automation_logs_contact_email_folder
  content_type = "application/x-directory"
}
resource "aws_s3_object" "phoenix_automation_logs_asset_activation_date_folder" {
  bucket       = aws_s3_bucket.sky_keplero_root_bucket.id
  key          = var.phoenix_automation_logs_asset_activation_date_folder
  content_type = "application/x-directory"
}
resource "aws_s3_object" "phoenix_automation_logs_contract_termination_reason_updater_folder" {
  bucket       = aws_s3_bucket.sky_keplero_root_bucket.id
  key          = var.phoenix_automation_logs_contract_termination_reason_folder
  content_type = "application/x-directory"
}
resource "aws_s3_object" "phoenix_automation_error_logs_folder" {
  bucket       = aws_s3_bucket.sky_keplero_root_bucket.id
  key          = var.phoenix_automation_error_logs_folder
  content_type = "application/x-directory"
}
resource "aws_s3_object" "phoenix_automation_error_logs_appflow_folder" {
  bucket       = aws_s3_bucket.sky_keplero_root_bucket.id
  key          = var.phoenix_automation_error_logs_appflow_folder
  content_type = "application/x-directory"
}
