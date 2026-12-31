terraform {
  required_version = ">= 1.9"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" {
  region = "eu-west-2"
}

module "logs" {
  source = "./modules/logs"

  bucket                  = "arkwarden-e2e-access-logs"
  tags                    = { Purpose = "access logs" }
  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
  versioning_status       = "Enabled"
  lifecycle_rule_id       = "expire"
  lifecycle_rule_status   = "Enabled"
  expiration_days         = 90
}
