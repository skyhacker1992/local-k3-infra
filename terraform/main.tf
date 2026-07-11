terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 4.67"
    }
  }
}

provider "aws" {
  region                      = "us-east-1"
  access_key                  = "test"
  secret_key                  = "test"
  skip_credentials_validation = true
  skip_metadata_api_check     = true
  skip_requesting_account_id  = true
  s3_use_path_style           = true

  endpoints {
    s3  = "http://localhost:4566"
    iam = "http://localhost:4566"
  }
}

module "app_assets_dev" {
  source      = "./modules/s3-bucket"
  bucket_name = "mycompany-app-assets-dev"
  environment = "dev"
  team        = "frontend"
}

module "data_lake_raw_prod" {
  source      = "./modules/s3-bucket"
  bucket_name = "mycompany-datalake-raw-prod"
  environment = "prod"
  team        = "data"
  enable_lifecycle = true
  expiration_days  = 2555
}

output "app_assets_dev_bucket" {
  value = module.app_assets_dev.bucket_id
}

output "data_lake_raw_prod_bucket" {
  value = module.data_lake_raw_prod.bucket_id
}