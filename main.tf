# Test fixture: deliberately insecure, never applied.
terraform {
  required_version = "~> 1.9"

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

variable "ebs_kms_key_arn" {
  type        = string
  description = "ARN of the customer-managed KMS key used to encrypt the EBS volume."
}

resource "aws_ebs_volume" "data" {
  availability_zone = "eu-west-2a"
  size              = 10
  encrypted         = true
  kms_key_id        = var.ebs_kms_key_arn
}
