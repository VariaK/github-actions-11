terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

resource "aws_s3_bucket" "assignment4" {
  bucket_prefix = "${var.bucket_prefix}${var.environment}-"

  tags = merge(var.tags, {
    Environment = var.environment
  })
}
