variable "aws_provider_info" {
  default = {}
}

variable "dmf_non_routable_private_subnet_name_AZ1" {
  type        = string
  description = "Non Routable Private Subnet AZ1 Name"
}

variable "dmf_non_routable_private_subnet_name_AZ2" {
  type        = string
  description = "Non Routable Private Subnet AZ2 Name"
}

variable "dmf_routable_private_subnet_name_AZ1" {
  type        = string
  description = "Routable Private Subnet AZ1 Name"
}

variable "dmf_routable_private_subnet_name_AZ2" {
  type        = string
  description = "Routable Private Subnet AZ2 Name"
}

variable "quill_config_layer" {
  type        = string
  description = "Quill Config Layer Name"
}

variable "s3_bucket" {
  type        = string
  description = "S3 Bucket Name"
}

variable "db_schema" {
  type        = string
  description = "Schema Name"
}

variable "db_table" {
  type        = string
  description = "Table Name"
}

variable "row_limit" {
  type        = string
  description = "Lambda CSV Upload record limit"
}

variable "secret_name" {
  type        = string
  description = "Secret Manager Name"
}

variable "keplero_bucket_policy" {
  type        = string
  description = "BUCKET POLICY"
}

variable "task_group" {
  type        = string
  description = "ECS TASK GROUP"
}

variable "dmf_vpc_id" {
  type        = string
  description = "VPC ID"
}

variable "security_group_id" {
  type        = string
  description = "SECURITY GROUP ID"
}

variable "keplero_secret_arn" {
  type        = string
  description = "keplero SECRET ARN"
}

variable "keplero_ecs_cluster" {
  type        = string
  description = "keplero ECS CLUSTER NAME"
}

variable "keplero_task_definition" {
  type        = string
  description = "keplero TASK DEFINITION"
}

variable "keplero_task_definition_revision" {
  type        = string
  description = "keplero TASK DEFINITION revision for Lambda to use"
}

variable "keplero_ecs_task_exec_role" {
  type        = string
  description = "keplero ECS TASK EXECUTION ROLE"
}

variable "keplero_ecs_task_role" {
  type        = string
  description = "keplero ECS TASK ROLE"
}

variable "kms_arn" {
  type        = string
  description = "KMS ARN"
}

variable "athena_results_bucket" {
  type        = string
  description = "BUCKET NAME"
}

variable "s3_target_bucket" {
  type        = string
  description = "PHOENIX TARGET BUCKET NAME"
}

variable "athena_database" {
  type        = string
  description = "PHOENIX DATABASE NAME"
}

variable "athena_output_location" {
  type        = string
  description = "PHOENIX ATHENA OUTPUT LOCATION"
}

variable "phoenix_table_name" {
  type        = string
  description = "PHOENIX TABLE NAME"
}

variable "athena_root_bucket" {
  type        = string
  description = "ATHENA ROOT BUCKET NAME"
}

variable "quill_config_layer_updated" {
  type        = string
  description = "Quill Config Layer Updated Name"
}

variable "appflow_secret_name" {
  type        = string
  description = "Appflow Secret Manager Name"
}

variable "appflow_secret_arn" {
  type        = string
  description = "APPFLOW SECRET ARN"
}