data "aws_s3_bucket" "keplero_root_bucket" {
  bucket = var.s3_bucket
}

data "aws_iam_policy" "keplero_bucket_policy" {
  name = var.keplero_bucket_policy
}

data "aws_security_group" "keplero_microservices_sg" {
  id = var.security_group_id
}

data "aws_secretsmanager_secret" "keplero_secret" {
  arn = var.keplero_secret_arn
}

data "aws_lambda_layer_version" "quill_config_layer" {
  layer_name = var.quill_config_layer
}

# Keplero ECS cluster
data "aws_ecs_cluster" "keplero_ecs_cluster" {
  cluster_name = var.keplero_ecs_cluster
}

#  ECS task execution role)
data "aws_iam_role" "keplero_ecs_task_exec_role" {
  name = var.keplero_ecs_task_exec_role
}

data "aws_iam_role" "keplero_ecs_task_role" {
  name = var.keplero_ecs_task_role
}

data "aws_s3_bucket" "athena_results_bucket" {
  bucket = var.athena_results_bucket
}

data "aws_s3_bucket" "athena_root_bucket" {
  bucket = var.athena_root_bucket
}

data "aws_lambda_layer_version" "quill_config_layer_updated" {
  layer_name = var.quill_config_layer_updated
}

data "aws_secretsmanager_secret" "appflow_secret" {
  arn = var.appflow_secret_arn
}