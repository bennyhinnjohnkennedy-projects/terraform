provider "aws" {

  #ignore_tags inserted by admin. do not remove
  ignore_tags {
    keys = ["cost_centre", "environment", "territory", "service", "billing_team"]
  }

  region = var.aws_provider_info["region"]
  #Profile removed by admin. You do not need it anymore

  assume_role {
    role_arn = var.aws_provider_info.role_arn
  }
}
