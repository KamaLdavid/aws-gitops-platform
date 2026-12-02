resource "aws_s3_bucket" "gitops_artifacts" {
  bucket = "aws-gitops-artifacts-kamal-2026-unique-new"
  tags = {
    Name      = "GitOps Artifacts"
    ManagedBy = "Terraform"
    Project   = "AWS-GitOps-Platform"
  }
}

resource "aws_s3_bucket_versioning" "gitops_artifacts" {
  bucket = aws_s3_bucket.gitops_artifacts.id

  versioning_configuration {
    status = "Enabled"
  }

}

resource "aws_s3_bucket_public_access_block" "gitops_artifacts" {
  bucket = aws_s3_bucket.gitops_artifacts.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true

}

resource "aws_s3_bucket_server_side_encryption_configuration" "gitops_artifacts" {
  bucket = aws_s3_bucket.gitops_artifacts.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }

}

resource "aws_s3_bucket_ownership_controls" "gitops_artifacts" {
  bucket = aws_s3_bucket.gitops_artifacts.id
  rule {
    object_ownership = "BucketOwnerEnforced"
  }

}


module "networking" {
  source = "./modules/networking"

  project_name         = var.project_name
  environment          = var.environment
  vpc_cidr             = var.vpc_cidr
  availability_zones   = var.availability_zones
  public_subnet_cidrs  = var.public_subnet_cidrs
  private_subnet_cidrs = var.private_subnet_cidrs
}

module "load_balance" {
  source = "./modules/load_balancer"

  project_name          = var.project_name
  environment           = var.environment
  vpc_id                = module.networking.vpc_id
  public_subnet_ids     = module.networking.pub_subnet_ids
  alb_security_group_id = module.networking.alb_security_group_id

}

module "ecr" {
  source = "./modules/ecr"

  project_name = var.project_name
  environment  = var.environment

}
