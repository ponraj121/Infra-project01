terraform {
  required_providers {
    aws = {
      source = "hashicorp/aws"
      version = "6.0"
    }
  }
  backend "s3" {
    bucket = "mybucket-1208-2026 "
    key    = "environments/dev/terraform.tfstate"
    region = "ap-south-1"
  }
}

provider "aws" {
  region = var.aws_region
}