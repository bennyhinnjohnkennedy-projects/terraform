###################################
# Quill Config Invoker PERMISSIONS #
###################################
resource "aws_lambda_permission" "allow_keplero_bucket" {
  statement_id  = "AllowLambdaExecutionFromKepleroBucket"
  action        = "lambda:InvokeFunction"
  function_name = aws_lambda_function.keplero_massive_repricing_trigger.arn
  principal     = "s3.amazonaws.com"
  source_arn    = data.aws_s3_bucket.keplero_root_bucket.arn
}

####################################
# Quill Config BUCKET NOTIFICATION #
####################################
resource "aws_s3_bucket_notification" "keplero_bucket_notification" {
  bucket = data.aws_s3_bucket.keplero_root_bucket.id

  lambda_function {
    lambda_function_arn = aws_lambda_function.keplero_massive_repricing_trigger.arn
    events              = ["s3:ObjectCreated:*"]
    id                  = "keplero_ecs_trigger_notification"
    filter_prefix       = "massive-repricing/input-files/"
    filter_suffix       = ".csv"
  }

  depends_on = [
    aws_lambda_permission.allow_keplero_bucket
  ]
}