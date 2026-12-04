resource "aws_iam_openid_connect_provider" "github_action" {
  url = "https://token.actions.githubusercontent.com"

  client_id_list = [
    "sts.amazonaws.com"
  ]
  tags = {
    Name      = "${var.project_name}-${var.environment}-oidc-provider"
    ManagedBy = "Terraform"
  }
}

data "aws_iam_policy_document" "github_action_assume_role" {
  statement {
    effect  = "Allow"
    actions = ["sts:AssumeRoleWithWebIdentity"]

    principals {
      type = "Federated"
      identifiers = [
        aws_iam_openid_connect_provider.github_action.arn
      ]
    }

    condition {
      test     = "StringEquals"
      variable = "token.actions.githubusercontent.com:aud"
      values   = ["sts.amazonaws.com"]
    }

    condition {
      test     = "StringEquals"
      variable = "token.actions.githubusercontent.com:sub"
      values   = ["repo:KamaLdavid@134226943/aws-gitops-platform@1480286274:ref:refs/heads/main"]
    }

  }

}

resource "aws_iam_role" "github_action" {
  name               = "${var.project_name}-${var.environment}-github-actions-role"
  assume_role_policy = data.aws_iam_policy_document.github_action_assume_role.json

  tags = {
    Name      = "${var.project_name}-${var.environment}-github-actions-role"
    ManagedBy = "Terraform"
  }

}


data "aws_iam_policy_document" "github_action_ecr_push" {
  statement {
    sid    = "AllowECRAuthorization"
    effect = "Allow"

    actions = [
      "ecr:GetAuthorizationToken"
    ]
    resources = ["*"]
  }

  statement {
    sid    = "AllowECRPush"
    effect = "Allow"

    actions = [
      "ecr:BatchCheckLayerAvailability",
      "ecr:CompleteLayerUpload",
      "ecr:BatchGetImage",
      "ecr:InitiateLayerUpload",
      "ecr:PutImage",
      "ecr:UploadLayerPart"
    ]

    resources = [
      "arn:aws:ecr:ap-southeast-2:179178995205:repository/aws-gitops-platform-dev-ecr"
    ]
  }

}

resource "aws_iam_role_policy" "github_action_ecr_push" {
  name   = "${var.project_name}-${var.environment}-ecr-push-policy"
  role   = aws_iam_role.github_action.id
  policy = data.aws_iam_policy_document.github_action_ecr_push.json

}