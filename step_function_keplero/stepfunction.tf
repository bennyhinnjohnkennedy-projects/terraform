# Data source for Step Functions assume role policy
data "aws_iam_policy_document" "sfn_assume_role" {
  statement {
    effect  = "Allow"
    actions = ["sts:AssumeRole"]
    principals {
      type        = "Service"
      identifiers = ["states.amazonaws.com"]
    }
  }
}

# IAM role for Step Functions execution
resource "aws_iam_role" "sfn_execution_role" {
  name               = "${var.step_function_name}-execution-role"
  assume_role_policy = data.aws_iam_policy_document.sfn_assume_role.json
}

# Policy for Lambda invocation
data "aws_iam_policy_document" "sfn_lambda_policy" {
  statement {
    effect = "Allow"
    actions = [
      "lambda:InvokeFunction"
    ]
    resources = [
      data.aws_lambda_function.step1_lambda.arn,
      data.aws_lambda_function.step2_lambda.arn,
      data.aws_lambda_function.step3_lambda.arn
    ]
  }
}

# Policy for SNS publishing
data "aws_iam_policy_document" "sfn_sns_policy" {
  statement {
    effect = "Allow"
    actions = [
      "sns:Publish"
    ]
    resources = [
      data.aws_sns_topic.sns_topic.arn
    ]
  }
}

# Policy for CloudWatch Logs
data "aws_iam_policy_document" "sfn_logs_policy" {
  statement {
    effect = "Allow"
    actions = [
      "logs:CreateLogDelivery",
      "logs:CreateLogStream",
      "logs:GetLogDelivery",
      "logs:UpdateLogDelivery",
      "logs:DeleteLogDelivery",
      "logs:ListLogDeliveries",
      "logs:PutLogEvents",
      "logs:PutResourcePolicy",
      "logs:DescribeResourcePolicies",
      "logs:DescribeLogGroups"
    ]
    resources = [
      "*"
    ]
  }
}

# Combined policy document
data "aws_iam_policy_document" "sfn_execution_policy" {
  source_policy_documents = [
    data.aws_iam_policy_document.sfn_lambda_policy.json,
    data.aws_iam_policy_document.sfn_sns_policy.json,
    data.aws_iam_policy_document.sfn_logs_policy.json
  ]
}

# IAM policy attachment
resource "aws_iam_role_policy" "sfn_execution_policy" {
  name   = "${var.step_function_name}-execution-policy"
  role   = aws_iam_role.sfn_execution_role.id
  policy = data.aws_iam_policy_document.sfn_execution_policy.json
}

# CloudWatch Logs group for Step Functions
resource "aws_cloudwatch_log_group" "sfn_logs" {
  name              = "/aws/stepfunctions/${var.step_function_name}"
  retention_in_days = 30
}

# Step Function State Machine
resource "aws_sfn_state_machine" "keplero_step_function" {
  name     = var.step_function_name
  role_arn = aws_iam_role.sfn_execution_role.arn
  definition = templatefile("${path.module}/stepfunction_definition.json", {
    step1_lambda_arn = data.aws_lambda_function.step1_lambda.arn,
    step2_lambda_arn = data.aws_lambda_function.step2_lambda.arn,
    step3_lambda_arn = data.aws_lambda_function.step3_lambda.arn,
    sns_topic_arn    = data.aws_sns_topic.sns_topic.arn
  })
  type = "STANDARD"

  logging_configuration {
    level                  = "ERROR"
    include_execution_data = false
    log_destination        = "${aws_cloudwatch_log_group.sfn_logs.arn}:*"
  }
}
