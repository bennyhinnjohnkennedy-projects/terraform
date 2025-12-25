#####################
# Quill Config Lambda #
#####################
data "archive_file" "keplero_massive_repricing_trigger_zip" {
  type        = "zip"
  source_dir  = "${path.module}/lambda_source_code/keplero_massive_repricing_trigger"
  output_path = "${path.module}/keplero_massive_repricing_trigger.zip"
}

resource "aws_lambda_function" "keplero_massive_repricing_trigger" {
  filename         = "${path.module}/keplero_massive_repricing_trigger.zip"
  function_name    = "keplero-massive-repricing-trigger"
  role             = aws_iam_role.keplero_lambda.arn
  handler          = "main.lambda_handler"
  runtime          = "python3.12"
  source_code_hash = filebase64sha256(data.archive_file.keplero_massive_repricing_trigger_zip.output_path)
  architectures    = ["arm64"]
  timeout          = 300
  layers           = [data.aws_lambda_layer_version.quill_config_layer_updated.arn]

  environment {
    variables = {
      SECRET_NAME = var.secret_name
      S3_BUCKET = var.s3_bucket
      DB_SCHEMA = var.db_schema
      DB_TABLE = var.db_table
      ROW_LIMIT = var.row_limit
      TASK_GROUP = var.task_group
      CLUSTER_NAME = var.keplero_ecs_cluster
      TASK_DEFINITION = var.keplero_task_definition_revision
      SUBNETS = join(",", [data.aws_subnet.dmf_non_routable_private_subnet_AZ1.id,data.aws_subnet.dmf_non_routable_private_subnet_AZ2.id])
      SECURITY_GROUPS= join(",", [data.aws_security_group.keplero_microservices_sg.id])
      
    }
  }

  vpc_config {
    subnet_ids         = [data.aws_subnet.dmf_non_routable_private_subnet_AZ1.id, data.aws_subnet.dmf_non_routable_private_subnet_AZ2.id]
    security_group_ids = [data.aws_security_group.keplero_microservices_sg.id]
  }

  depends_on = [
    data.archive_file.keplero_massive_repricing_trigger_zip
  ]
}

########Phoenix_automation_athena_connector##########
data "archive_file" "phoenix_automation_athena_connector_zip" {
  type        = "zip"
  source_dir  = "${path.module}/lambda_source_code/phoenix_automation_athena_connector"
  output_path = "${path.module}/phoenix_automation_athena_connector.zip"
}

resource "aws_lambda_function" "phoenix_automation_athena_connector" {
  filename         = "${path.module}/phoenix_automation_athena_connector.zip"
  function_name    = "phoenix-automation-athena-connector"
  role             = aws_iam_role.keplero_lambda.arn
  handler          = "main.lambda_handler"
  runtime          = "python3.12"
  source_code_hash = filebase64sha256(data.archive_file.phoenix_automation_athena_connector_zip.output_path)
  architectures    = ["arm64"]
  timeout          = 900
  layers           = [data.aws_lambda_layer_version.quill_config_layer_updated.arn]

  environment {
    variables = {
      SECRET_NAME = var.secret_name
      S3_TARGET_BUCKET = var.s3_target_bucket
      SCHEMA_NAME = var.db_schema
      TABLE_NAME = var.phoenix_table_name
      ATHENA_DATABASE = var.athena_database
      ATHENA_OUTPUT_LOCATION = var.athena_output_location
    }
  }

  vpc_config {
    subnet_ids         = [data.aws_subnet.dmf_non_routable_private_subnet_AZ1.id, data.aws_subnet.dmf_non_routable_private_subnet_AZ2.id]
    security_group_ids = [data.aws_security_group.keplero_microservices_sg.id]
  }

  depends_on = [
    data.archive_file.phoenix_automation_athena_connector_zip
  ]
}

########Phoenix_automation_appflow_connector##########
data "archive_file" "phoenix_automation_appflow_connector_zip" {
  type        = "zip"
  source_dir  = "${path.module}/lambda_source_code/phoenix_automation_appflow_connector"
  output_path = "${path.module}/phoenix_automation_appflow_connector.zip"
}

resource "aws_lambda_function" "phoenix_automation_appflow_connector" {
  filename         = "${path.module}/phoenix_automation_appflow_connector.zip"
  function_name    = "phoenix-automation-appflow-connector"
  role             = aws_iam_role.keplero_lambda.arn
  handler          = "main.lambda_handler"
  runtime          = "python3.12"
  source_code_hash = filebase64sha256(data.archive_file.phoenix_automation_appflow_connector_zip.output_path)
  architectures    = ["arm64"]
  timeout          = 900
  layers           = [data.aws_lambda_layer_version.quill_config_layer_updated.arn]

  environment {
    variables = {
      SECRET_NAME = var.secret_name
      APPFLOW_SECRET_NAME = var.appflow_secret_name
    }
  }

  vpc_config {
    subnet_ids         = [data.aws_subnet.dmf_non_routable_private_subnet_AZ1.id, data.aws_subnet.dmf_non_routable_private_subnet_AZ2.id]
    security_group_ids = [data.aws_security_group.keplero_microservices_sg.id]
  }

  depends_on = [
    data.archive_file.phoenix_automation_appflow_connector_zip
  ]
}

########Phoenix_automation_rds_connector##########
data "archive_file" "phoenix_automation_rds_connector_zip" {
  type        = "zip"
  source_dir  = "${path.module}/lambda_source_code/phoenix_automation_rds_connector"
  output_path = "${path.module}/phoenix_automation_rds_connector.zip"
}

resource "aws_lambda_function" "phoenix_automation_rds_connector" {
  filename         = "${path.module}/phoenix_automation_rds_connector.zip"
  function_name    = "phoenix-automation-rds-connector"
  role             = aws_iam_role.keplero_lambda.arn
  handler          = "main.lambda_handler"
  runtime          = "python3.12"
  source_code_hash = filebase64sha256(data.archive_file.phoenix_automation_rds_connector_zip.output_path)
  architectures    = ["arm64"]
  timeout          = 900
  layers           = [data.aws_lambda_layer_version.quill_config_layer_updated.arn]

  environment {
    variables = {
      SECRET_NAME = var.secret_name
      S3_TARGET_BUCKET = var.s3_target_bucket
      SCHEMA_NAME = var.db_schema
      TABLE_NAME = var.phoenix_table_name
    }
  }

  vpc_config {
    subnet_ids         = [data.aws_subnet.dmf_non_routable_private_subnet_AZ1.id, data.aws_subnet.dmf_non_routable_private_subnet_AZ2.id]
    security_group_ids = [data.aws_security_group.keplero_microservices_sg.id]
  }

  depends_on = [
    data.archive_file.phoenix_automation_rds_connector_zip
  ]
}