variable "aws_provider_info" {
  default = {}
}

variable "keplero_load_balancer_name" {
  type        = string
  description = "KEPLERO Load Balancer Name"
  default     = ""
}

variable "dmf_private_subnet_name_AZ1" {
  type        = string
  description = "Private Subnet AZ1 Name"
}

variable "dmf_private_subnet_name_AZ2" {
  type        = string
  description = "Private Subnet AZ2 Name"
}

variable "dmf_vpc_id" {
  type        = string
  description = "VPC ID"
}

variable "keplero_root_bucket_name" {
  type        = string
  description = "Keplero alb BUCKET NAME"
}
