data "aws_lambda_function" "step1_lambda" {
  function_name = var.step1_lambda_name
}

data "aws_lambda_function" "step2_lambda" {
  function_name = var.step2_lambda_name
}

data "aws_lambda_function" "step3_lambda" {
  function_name = var.step3_lambda_name
}

data "aws_sns_topic" "sns_topic" {
  name = var.sns_topic_name
}