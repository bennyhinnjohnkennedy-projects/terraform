variable "aws_provider_info" {
  default = {}
}

variable "keplero_root_bucket_name" {
  type        = string
  description = "BUCKET NAME"
}

variable "keplero_alb_name" {
  type        = string
  description = "Keplero alb name"
}

variable "keplero_alb_log_expiration_days" {
  type        = number
  description = "Keplero alb logs expiration days"
}

variable "keplero_root_bucket_input_folder" {
  type        = string
  description = "BUCKET INPUT FOLDER NAME"
}

variable "keplero_root_bucket_error_folder" {
  type        = string
  description = "BUCKET ERROR FOLDER NAME"
}

variable "keplero_root_bucket_processed_folder" {
  type        = string
  description = "BUCKET PROCESSED FOLDER NAME"
}

variable "phoenix_automation_appflow_contact_email_folder" {
  type        = string
  description = "S3 folder for phoenix automation appflow contact email updater"
}

variable "phoenix_automation_appflow_asset_activation_date_folder" {
  type        = string
  description = "S3 folder for phoenix automation appflow asset activation date updater"
}

variable "phoenix_automation_logs_contact_email_folder" {
  type        = string
  description = "S3 folder for phoenix automation logs contact email updater"
}

variable "phoenix_automation_logs_asset_activation_date_folder" {
  type        = string
  description = "S3 folder for phoenix automation logs asset activation date updater"
}

variable "phoenix_automation_error_logs_folder" {
  type        = string
  description = "S3 folder for phoenix automation error logs"
}

variable "phoenix_automation_error_logs_appflow_folder" {
  type        = string
  description = "S3 folder for phoenix automation error logs from appflow"
}

variable "phoenix_automation_appflow_contract_termination_reason_folder" {
  type        = string
  description = "S3 folder for phoenix automation logs asset activation date updater"
}

variable "phoenix_automation_logs_contract_termination_reason_folder" {
  type        = string
  description = "S3 folder for phoenix automation logs asset activation date updater"
}
