#### Repository Access Policy
data "aws_iam_policy_document" "ecr_repo_iam_policy_document" {
  statement {
    actions = ["ecr:*"]
    effect  = "Allow"
    principals {
      identifiers = [
        "arn:aws:iam::471112887059:root",
        "arn:aws:iam::851725212223:root",
        "arn:aws:iam::443370689731:root",
        "arn:aws:iam::654654357496:root"
      ]
      type = "AWS"
    }
  }
}

#### keplero massive repricing Repository
resource "aws_ecr_repository" "keplero_massive_repricing" {

  name                 = "ita-keplero-massive-repricing"
  image_tag_mutability = "MUTABLE"

  image_scanning_configuration {
    scan_on_push = true
  }
}

resource "aws_ecr_repository_policy" "keplero_massive_repricing_repo_policy" {
  repository = aws_ecr_repository.keplero_massive_repricing.name
  policy     = data.aws_iam_policy_document.ecr_repo_iam_policy_document.json
}
