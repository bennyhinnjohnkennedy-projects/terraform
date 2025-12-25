# keplero ECS TASK EXECUTION ROLE
resource "aws_iam_role" "keplero_microservice_ecs_task_execution_role" {
  name = "keplero-microservice-ecs-task-execution-role"
  assume_role_policy = jsonencode({
    "Version" : "2012-10-17",
    "Statement" : [{
      "Effect" : "Allow",
      "Principal" : {
        "Service" : "ecs-tasks.amazonaws.com"
      },
      "Action" : "sts:AssumeRole"
    }]
  })
}

resource "aws_iam_role_policy_attachment" "keplero_microservice_ecs_execution_role_attachment" {
  role       = aws_iam_role.keplero_microservice_ecs_task_execution_role.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AmazonECSTaskExecutionRolePolicy"
}


# keplero ECS TASK ROLE≥
resource "aws_iam_role" "keplero_microservice_ecs_task_role" {
  name = "keplero-microservice-task-role"
  assume_role_policy = jsonencode({
    "Version" : "2012-10-17",
    "Statement" : [{
      "Effect" : "Allow",
      "Principal" : {
        "Service" : "ecs-tasks.amazonaws.com"
      },
      "Action" : "sts:AssumeRole"
    }]
  })
}

resource "aws_iam_role_policy" "keplero_microservice_ecs_task_execution_role_policy" {
  name = "AllowSecretsManagerAccess"
  role = aws_iam_role.keplero_microservice_ecs_task_role.name

  policy = jsonencode({
    "Version" : "2012-10-17",
    "Statement" : [{
      "Effect" : "Allow",
      "Action" : "secretsmanager:GetSecretValue",
      "Resource" : "${data.aws_secretsmanager_secret.keplero_secret.arn}"
    }]
  })
}

#### keplero Bucket Policy
resource "aws_iam_policy" "keplero_bucket_policy" {
  name        = "keplero-bucket-policy"
  description = "Policy to allow access from keplero containers to S3 Bucket"
  policy = templatefile("${path.module}/policies/keplero-microservice-bucket-policy.json", {
    keplero-root-bucket-arn = data.aws_s3_bucket.keplero_root_bucket.arn
  })
}

resource "aws_iam_role_policy_attachment" "keplero_bucket_policy_attach" {
  role       = aws_iam_role.keplero_microservice_ecs_task_role.name
  policy_arn = aws_iam_policy.keplero_bucket_policy.arn
}