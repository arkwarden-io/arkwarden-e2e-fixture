# Test fixture: deliberately insecure, never applied.
terraform {
  required_version = ">= 1.9.0"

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

resource "aws_ebs_volume" "data" {
  availability_zone = "eu-west-2a"
  size              = 10
  encrypted         = false
}
