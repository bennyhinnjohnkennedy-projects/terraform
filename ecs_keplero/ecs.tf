resource "aws_ecs_cluster" "keplero" {
  name = var.keplero_cluster_name
}