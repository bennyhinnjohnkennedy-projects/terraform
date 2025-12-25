variable "aws_provider_info" {
  default = {}
}

variable "step_function_name" {
  type        = string
  description = "Name of the Step Function"
  default     = "phoenix-automation-step-function"
}


variable "step1_lambda_name" {
  type        = string
  description = "STEP 1 LAMBDA NAME"
}

variable "step2_lambda_name" {
  type        = string
  description = "STEP 1 LAMBDA NAME"
}

variable "step3_lambda_name" {
  type        = string
  description = "STEP 1 LAMBDA NAME"
}

variable "sns_topic_name" {
  type        = string
  description = "SNS TOPIC NAME"
}