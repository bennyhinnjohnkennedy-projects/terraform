variable "aws_provider_info" {
  default = {}
}

variable "tags" {
  type = map(string)
}

variable "dmf_vpc_id" {
  type        = string
  description = "VPC ID"
}

variable "dmf_vpc_cidr_blocks" {
  type        = set(string)
  description = "VPC CIDR Blocks"
}

variable "streamline_autoscaling_max_size" {
  type        = number
  description = "Streamline Autoscaling max instance number"
}

variable "streamline_autoscaling_min_size" {
  type        = number
  description = "Streamline Autoscaling min instance number"
}

variable "streamline_autoscaling_desired_capacity" {
  type        = number
  description = "Streamline Autoscaling instance desired capacity"
}

variable "streamline_autoscaling_instanceType" {
  type        = string
  description = "Streamline Autoscaling Instance Type"
}

variable "streamline_autoscaling_kp" {
  type        = string
  description = "Streamline Autoscaling instance Public SSH Key"
}

variable "dmf_non_routable_private_subnet_name_AZ1" {
  type        = string
  description = "Non Routable Private Subnet AZ1 Name"
}

variable "dmf_non_routable_private_subnet_name_AZ2" {
  type        = string
  description = "Non Routable Private Subnet AZ2 Name"
}

variable "streamline_etl_cluster_name" {
  type        = string
  description = "Streamline ECS Cluster Name"
}

variable "streamline_autoscaling_group_name" {
  type        = string
  description = "Streamline autoscaling group name"
}

variable "ecs_agent_cleanup_wait_time" {
  type        = string
  description = "Time waited by the ecs agent before cleaning up all unused containers inside the EC2 instance (E.g. 1m, 1h)"
}

variable "streamline_root_bucket_name" {
  type        = string
  description = "Streamline root bucket name"
}
