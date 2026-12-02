variable "aws_region" {
  description = "AWS region where the S3 bucket will be created"
  type        = string
}

variable "bucket_prefix" {
  description = "Prefix used to generate the globally unique S3 bucket name"
  type        = string
}

variable "tags" {
  description = "Tags applied to the S3 bucket"
  type        = map(string)
}
variable "environment" {
  description = "Deployment environment"
  type        = string

  validation {
    condition     = contains(["dev", "stage", "prod"], var.environment)
    error_message = "Environment must be dev, stage, or prod."
  }
}
