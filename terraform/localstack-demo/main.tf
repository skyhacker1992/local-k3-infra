terraform {
  required_providers {
    aws = {
    source  = "hashicorp/aws"
    version = "~> 4.67"
  }
    random = {
      source  = "hashicorp/random"
      version = "~> 3.0"
    }
  }
}

variable "localstack_endpoint" {
  description = "LocalStack endpoint"
  type        = string
  default     = "http://localhost:4566"
}

provider "aws" {
  region                      = "us-east-1"
  access_key                  = "test"
  secret_key                  = "test"
  skip_credentials_validation = true
  skip_metadata_api_check     = true
  skip_requesting_account_id  = true

  # This is the important one many people miss
  s3_use_path_style = true

  endpoints {
    s3  = "http://localhost:4566"
    iam = "http://localhost:4566"
  }
}

resource "random_id" "bucket_suffix" {
  byte_length = 4
}

resource "aws_s3_bucket" "demo_bucket" {
  bucket = "my-demo-bucket-${random_id.bucket_suffix.hex}"
}

resource "aws_iam_role" "demo_role" {
  name = "demo-execution-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Action    = "sts:AssumeRole"
      Effect    = "Allow"
      Principal = {
        Service = "ec2.amazonaws.com"
      }
    }]
  })
}

output "bucket_name" {
  value = aws_s3_bucket.demo_bucket.id
}

output "role_arn" {
  value = aws_iam_role.demo_role.arn
}