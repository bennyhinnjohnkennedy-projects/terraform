resource "aws_cloudwatch_log_group" "keplero_microservices_logs" {
  name              = "/ecs/${var.keplero_cluster_name}/keplero-massive-repricing"
  retention_in_days = 30
}