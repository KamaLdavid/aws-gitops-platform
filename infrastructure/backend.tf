terraform {
  backend "s3" {
    bucket       = "aws-gitops-tfstate-backend-asta"
    key          = "platform/terraform.statefile"
    region       = "ap-southeast-2"
    encrypt      = true
    use_lockfile = true

  }
}