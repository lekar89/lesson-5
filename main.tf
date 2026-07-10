terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.53"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}

# -----------------------------
# S3 Backend + DynamoDB
# -----------------------------
module "s3_backend" {
  source = "./modules/s3-backend"

  bucket_name = "terraform-state-bucket-vl-01"
  table_name  = "terraform-locks"
}

# -----------------------------
# VPC
# -----------------------------
module "vpc" {
  source = "./modules/vpc"

  vpc_name       = "lesson-5-vpc"
  vpc_cidr_block = "10.0.0.0/16"

  public_subnets = [
    "10.0.1.0/24",
    "10.0.2.0/24",
    "10.0.3.0/24"
  ]

  private_subnets = [
    "10.0.4.0/24",
    "10.0.5.0/24",
    "10.0.6.0/24"
  ]

  availability_zones = [
    "us-east-1a",
    "us-east-1b",
    "us-east-1c"
  ]
}

# -----------------------------
# Elastic Container Registry
# -----------------------------
module "ecr" {
  source = "./modules/ecr"

  ecr_name     = "lesson-5-ecr"
  scan_on_push = true
}