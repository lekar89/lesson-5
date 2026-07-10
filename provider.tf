provider "aws" {
  region = "us-east-1"

  default_tags {
    tags = {
      Project = "lesson-5"
      Owner   = "terraform"
    }
  }
}