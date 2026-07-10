terraform {
  backend "s3" {
    bucket         = "terraform-state-bucket-vl-01"
    key            = "lesson-5/terraform.tfstate"
    region         = "us-east-1"
    encrypt        = true
    dynamodb_table = "terraform-locks"
    use_lockfile   = true
  }
}