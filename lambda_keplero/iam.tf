#### keplero_lambda role
resource "aws_iam_role" "keplero_lambda" {
  name = "keplero-lambda"
  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          Service = "lambda.amazonaws.com"
        }
      }
    ]
  })
}

#To add keplero bucket policy
resource "aws_iam_role_policy_attachment" "keplero_bucket_policy_attach" {
  role       = aws_iam_role.keplero_lambda.name
  policy_arn = data.aws_iam_policy.keplero_bucket_policy.arn
}

resource "aws_iam_role_policy" "keplero_secret_manager_policy" {
  name = "AllowSecretsManagerAccess"
  role = aws_iam_role.keplero_lambda.name

  policy = jsonencode({
    "Version" : "2012-10-17",
    "Statement" : [{
      "Effect" = "Allow",
      "Action" = [
        "secretsmanager:GetSecretValue",
        "secretsmanager:UpdateSecret",
        "secretsmanager:PutSecretValue"
      ],
      "Resource" =[
        "${data.aws_secretsmanager_secret.keplero_secret.arn}",
        "${data.aws_secretsmanager_secret.appflow_secret.arn}"
      ]
    }]
  })
}

resource "aws_iam_role_policy_attachment" "lambda_dmf_task_deployer_basic_exec_role_attach" {
  role       = aws_iam_role.keplero_lambda.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"
}

resource "aws_iam_role_policy_attachment" "iam_role_policy_attachment_lambda_vpc_access_execution" {
  role       = aws_iam_role.keplero_lambda.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AWSLambdaVPCAccessExecutionRole"
}

#### keplero Bucket File  Delete Policy
resource "aws_iam_policy" "keplero_s3_delete_policy" {
  name        = "keplero-s3-delete-policy"
  description = "Allow Lambda to delete objects from a specific S3 bucket"

  policy = jsonencode({
    Version = "2012-10-17",
    Statement = [
      {
        Effect = "Allow",
        Action = [
          "s3:DeleteObject"
        ],
        Resource = [
           "${data.aws_s3_bucket.keplero_root_bucket.arn}/*"
        ]
      }
    ]
  })
}

resource "aws_iam_role_policy_attachment" "attach_keplero_s3_delete_policy" {
  role       = aws_iam_role.keplero_lambda.name
  policy_arn = aws_iam_policy.keplero_s3_delete_policy.arn
}


#### keplero ECS Invoke
resource "aws_iam_policy" "keplero_ecs_invoke_policy" {
  name        = "keplero-ecs-invoke-policy"
  description = "Allow Lambda to run ECS Keplero Microservice task in the keplero cluster"
  policy = jsonencode({
    "Version": "2012-10-17",
    "Statement": [
        {
            "Effect": "Allow",
            "Action": [
                "ecs:ListTasks",
                "ecs:DescribeTasks"
            ],
            "Resource": "*"
        },
        {
            "Effect": "Allow",
            "Action": [
                "ecs:RunTask",
                "ecs:StartTask"
            ],
            "Resource": [
                "${var.keplero_task_definition}"
            ]
        },
        {
            "Effect": "Allow",
            "Action": "iam:PassRole",
            "Resource": [
                "${data.aws_iam_role.keplero_ecs_task_exec_role.arn}",
                "${data.aws_iam_role.keplero_ecs_task_role.arn}"
            ]
        }
    ]
})
}


resource "aws_iam_role_policy_attachment" "attach_keplero_dms_invoke_policy" {
  role       = aws_iam_role.keplero_lambda.name
  policy_arn = aws_iam_policy.keplero_ecs_invoke_policy.arn
}

#### Phoenix automation policies
resource "aws_iam_policy" "phoenix_automation_policy" {
  name        = "phoenix-automation-athena-policy"
  description = "Allow Lambda to access Athena"
  policy = jsonencode({
    "Version": "2012-10-17",
    "Statement": [
      {
        "Sid": "AllowAthenaQueryExecution",
        "Effect": "Allow",
        "Action": [
          "athena:StartQueryExecution",
          "athena:GetQueryExecution",
          "athena:GetQueryResults"
        ],
        "Resource": "*"
      },
      {
        "Sid": "AllowGlueAccessForAthena",
        "Effect": "Allow",
        "Action": [
          "glue:GetDatabase",
          "glue:GetTable",
          "glue:GetPartitions",
          "glue:GetDatabases",
          "glue:GetTables"
        ],
        "Resource": "*"
      },
      {
        "Sid": "AllowS3AccessForQueryResults",
        "Effect": "Allow",
        "Action": [
          "s3:GetBucketLocation",
          "s3:GetObject",
          "s3:ListBucket",
          "s3:ListBucketMultipartUploads",
          "s3:ListMultipartUploadParts",
          "s3:AbortMultipartUpload",
          "s3:PutObject"
        ],
        "Resource": [
          "${data.aws_s3_bucket.keplero_root_bucket.arn}",
          "${data.aws_s3_bucket.athena_results_bucket.arn}",
          "${data.aws_s3_bucket.athena_root_bucket.arn}",
          "${data.aws_s3_bucket.keplero_root_bucket.arn}/*",
          "${data.aws_s3_bucket.athena_results_bucket.arn}/*",
          "${data.aws_s3_bucket.athena_root_bucket.arn}/*"
        ]
      },
      {
        "Effect": "Allow",
        "Action": "appflow:*",
        "Resource": "*"
      },
      {
        "Effect": "Allow",
        "Action": [
          "kms:Decrypt",
          "kms:GenerateDataKey"
        ],
        "Resource": var.kms_arn
      },
      {
        "Sid": "AllowLogging",
        "Effect": "Allow",
        "Action": [
          "logs:CreateLogGroup",
          "logs:CreateLogStream",
          "logs:PutLogEvents"
        ],
        "Resource": "*"
      }
    ]
  })
}

resource "aws_iam_role_policy_attachment" "attach_phoenix_automation_athena_policy" {
  role       = aws_iam_role.keplero_lambda.name
  policy_arn = aws_iam_policy.phoenix_automation_policy.arn
}

