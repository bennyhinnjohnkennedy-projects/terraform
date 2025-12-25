#### Streamline and DMF Autoscaling Assume Role
data "aws_iam_policy_document" "ecs_autoscaling_assume_role_policy" {
  statement {
    actions = ["sts:AssumeRole"]

    principals {
      type = "Service"
      identifiers = [
        "ec2.amazonaws.com",
        "ecs.amazonaws.com"
      ]
    }
  }
}

#### Streamline Autoscaling Role and Attachments
resource "aws_iam_role" "streamline_autoscaling_role" {
  name               = "streamline-autoscaling-instance-role"
  assume_role_policy = data.aws_iam_policy_document.ecs_autoscaling_assume_role_policy.json
}

resource "aws_iam_role_policy_attachment" "streamline_autoscaling_role_ssm_policy_attachment" {
  role       = aws_iam_role.streamline_autoscaling_role.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
}

## Mandatory policy to enable Autoscaling Instances registration as Container Service Instance
resource "aws_iam_role_policy_attachment" "streamline_autoscaling_role_ecs_policy_attachment" {
  role       = aws_iam_role.streamline_autoscaling_role.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AmazonEC2ContainerServiceforEC2Role"
}
#### Streamline Root Bucket Policy
resource "aws_iam_policy" "streamline_root_bucket_policy" {
  name        = "streamline-autoscaling-root-bucket-policy"
  description = "Policy to allow access from Streamline containers to streamline root bucket"
  policy = templatefile("${path.module}/policies/streamline-ecs-bucket-policy.json", {
    streamline-root-bucket-arn = data.aws_s3_bucket.streamline_root_bucket.arn
  })
}

resource "aws_iam_role_policy_attachment" "streamline_root_bucket_policy_attach" {
  role       = aws_iam_role.streamline_autoscaling_role.name
  policy_arn = aws_iam_policy.streamline_root_bucket_policy.arn
}

#### Streamline CodeCommit Policy
resource "aws_iam_policy" "streamline_codecommit_policy" {
  name        = "streamline-autoscaling-codecommit-policy"
  description = "Policy to allow access from Streamline containers to codecommit"
  policy      = file("${path.module}/policies/streamline-ecs-codecommit-policy.json")
}

resource "aws_iam_role_policy_attachment" "streamline_codecommit_policy_attach" {
  role       = aws_iam_role.streamline_autoscaling_role.name
  policy_arn = aws_iam_policy.streamline_codecommit_policy.arn
}

#### Streamline SNS Policy
resource "aws_iam_policy" "streamline_sns_policy" {
  name        = "streamline-autoscaling-sns-policy"
  description = "Policy to allow access from Streamline containers to sns"
  policy      = file("${path.module}/policies/streamline-ecs-sns-policy.json")
}

resource "aws_iam_role_policy_attachment" "streamline_sns_policy_attach" {
  role       = aws_iam_role.streamline_autoscaling_role.name
  policy_arn = aws_iam_policy.streamline_sns_policy.arn
}

#### Streamline Autoscaling Instance Profile
resource "aws_iam_instance_profile" "streamline_autoscaling_instance_profile" {
  name = "streamline-autoscaling-instance-profile"
  role = aws_iam_role.streamline_autoscaling_role.name
}

#### S3 Datasource
data "aws_s3_bucket" "streamline_root_bucket" {
  bucket = var.streamline_root_bucket_name
}