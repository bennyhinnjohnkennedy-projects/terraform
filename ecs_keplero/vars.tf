variable "aws_provider_info" {
  default = {}
}

variable "keplero_cluster_name" {
  type        = string
  description = "KEPLERO ECS Cluster Name"
}
variable "dmf_vpc_id" {
  type        = string
  description = "VPC ID"
}
variable "keplero_root_bucket_name" {
  type        = string
  description = "BUCKET NAME"
}
variable "keplero_secret_arn" {
  type        = string
  description = "KEPLERO SECRET MANAGER ARN"
}